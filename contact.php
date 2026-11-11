<?php
declare(strict_types=1);

session_start();

$config = require __DIR__ . '/config.php';

$isAjax = strtolower($_SERVER['HTTP_X_REQUESTED_WITH'] ?? '') === 'xmlhttprequest'
    || str_contains($_SERVER['HTTP_ACCEPT'] ?? '', 'application/json');

function respond(bool $ok, string $status, string $message, int $code = 200, array $errors = []): void
{
    global $isAjax;

    if ($isAjax) {
        http_response_code($code);
        header('Content-Type: application/json; charset=utf-8');
        header('Cache-Control: no-store');
        echo json_encode(['ok' => $ok, 'message' => $message, 'errors' => (object) $errors], JSON_UNESCAPED_UNICODE);
        exit;
    }

    header('Location: index.php?status=' . urlencode($status) . '#contact', true, 303);
    exit;
}

if (($_SERVER['REQUEST_METHOD'] ?? 'GET') !== 'POST') {
    header('Allow: POST');
    respond(false, 'error', 'Method not allowed.', 405);
}

// Bots fill every field, humans never see this one.
if (!empty($_POST['website'])) {
    respond(true, 'sent', 'Thank you! Your inquiry has been sent. Our team will get back to you shortly.');
}

$token = (string) ($_POST['csrf_token'] ?? '');
if ($token === '' || empty($_SESSION['csrf_token']) || !hash_equals($_SESSION['csrf_token'], $token)) {
    respond(false, 'error', 'Your session has expired. Please refresh the page and try again.', 419);
}

$now = time();
$last = (int) ($_SESSION['last_inquiry_at'] ?? 0);
if ($last && ($now - $last) < (int) $config['throttle_seconds']) {
    respond(false, 'error', 'You have just sent a message. Please wait a few seconds before sending another.', 429);
}

$clean = static function (string $key, int $max): string {
    $value = trim((string) ($_POST[$key] ?? ''));
    $value = preg_replace('/[\x00-\x08\x0B\x0C\x0E-\x1F\x7F]/u', '', $value) ?? '';
    return mb_substr($value, 0, $max);
};
$singleLine = static fn (string $v): string => trim(preg_replace('/[\r\n]+/', ' ', $v) ?? '');

$name    = $singleLine($clean('name', 120));
$email   = $singleLine($clean('email', 160));
$company = $singleLine($clean('company', 160));
$phone   = $singleLine($clean('phone', 40));
$message = $clean('message', 4000);

$errors = [];
if ($name === '') {
    $errors['name'] = 'Please enter your name.';
}
if ($email === '' || !filter_var($email, FILTER_VALIDATE_EMAIL)) {
    $errors['email'] = 'Please enter a valid email address.';
}
if ($phone !== '' && !preg_match('/^[0-9+()\-\s]{6,40}$/', $phone)) {
    $errors['phone'] = 'Please enter a valid phone number.';
}
if ($message === '') {
    $errors['message'] = 'Please tell us a little about your needs.';
}
if ($errors) {
    respond(false, 'invalid', 'Please complete the highlighted fields.', 422, $errors);
}

$ip = $_SERVER['REMOTE_ADDR'] ?? 'unknown';
$submittedAt = date('Y-m-d H:i:s T');

$body = implode("\n", [
    'New inquiry from the ORYX website',
    str_repeat('-', 40),
    "Name:     {$name}",
    "Email:    {$email}",
    'Company:  ' . ($company !== '' ? $company : '—'),
    'Phone:    ' . ($phone !== '' ? $phone : '—'),
    '',
    'Message:',
    $message,
    '',
    str_repeat('-', 40),
    "Submitted: {$submittedAt}",
    "IP:        {$ip}",
]);

$encodedSubject = '=?UTF-8?B?' . base64_encode($config['mail_subject'] . ' — ' . $name) . '?=';
$encodedFromName = '=?UTF-8?B?' . base64_encode($config['mail_from_name']) . '?=';
$headers = [
    'From' => "{$encodedFromName} <{$config['mail_from']}>",
    'Reply-To' => $email,
    'MIME-Version' => '1.0',
    'Content-Type' => 'text/plain; charset=UTF-8',
    'Content-Transfer-Encoding' => '8bit',
    'X-Mailer' => 'PHP/' . PHP_VERSION,
];

$mailSent = @mail($config['mail_to'], $encodedSubject, $body, $headers, '-f' . $config['mail_from']);

$logged = false;
$logFile = $config['log_file'];
$logDir = dirname($logFile);
if (is_dir($logDir) || @mkdir($logDir, 0750, true)) {
    $record = json_encode([
        'at' => $submittedAt,
        'name' => $name,
        'email' => $email,
        'company' => $company,
        'phone' => $phone,
        'message' => $message,
        'ip' => $ip,
        'mailed' => $mailSent,
    ], JSON_UNESCAPED_UNICODE);
    $logged = @file_put_contents($logFile, $record . PHP_EOL, FILE_APPEND | LOCK_EX) !== false;
}

if (!$mailSent && !$logged) {
    respond(false, 'error', 'We could not send your message right now. Please email us at ' . $config['mail_to'] . '.', 500);
}

$_SESSION['last_inquiry_at'] = $now;
respond(true, 'sent', 'Thank you! Your inquiry has been sent. Our team will get back to you shortly.');
