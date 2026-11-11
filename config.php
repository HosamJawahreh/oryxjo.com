<?php

return [
    // Where inquiries are delivered.
    'mail_to' => 'info@oryxjo.com',

    // Must be an address on your own domain, otherwise most mail servers reject the message (SPF/DMARC).
    'mail_from' => 'no-reply@oryxjo.com',
    'mail_from_name' => 'ORYX Website',

    'mail_subject' => 'New website inquiry',

    // Every valid submission is also appended here so no lead is lost if mail() is unavailable.
    'log_file' => __DIR__ . '/storage/inquiries.log',

    // Minimum seconds between two submissions from the same visitor.
    'throttle_seconds' => 30,
];
