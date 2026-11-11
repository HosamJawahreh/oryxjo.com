<?php

function oryx_logo(string $variant = 'header'): string
{
    $palettes = [
        'header' => [
            'blueTop' => '#2477ea', 'blueBottom' => '#0b47ad',
            'ringTop' => '#2477ea', 'ringBottom' => '#0b47ad',
            'sub' => '#0b2a6e', 'tag' => '#2f6fcf', 'sep' => '#8ea3c2', 'accent' => '#2f6fcf',
        ],
        'footer' => [
            'blueTop' => '#46a2ff', 'blueBottom' => '#1e72e6',
            'ringTop' => '#bcd9ff', 'ringBottom' => '#4f95e8',
            'sub' => '#8cc0f7', 'tag' => '#9fb3cc', 'sep' => '#5d7391', 'accent' => '#ff7a1f',
        ],
    ];
    static $instance = 0;
    $instance++;
    $c = $palettes[$variant] ?? $palettes['header'];
    // Unique per instance: a gradient defined inside a hidden copy (e.g. the closed mobile menu) would blank out every other copy.
    $id = 'oryx-' . $variant . '-' . $instance;

    return <<<SVG
<svg class="oryx-logo oryx-logo--{$variant}" viewBox="88 36 712 216" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="ORYX Smart Business Solutions">
  <defs>
    <linearGradient id="{$id}-blue" x1="0" y1="0" x2="0" y2="1">
      <stop offset="0" stop-color="{$c['blueTop']}"/><stop offset="1" stop-color="{$c['blueBottom']}"/>
    </linearGradient>
    <linearGradient id="{$id}-ring" x1="0" y1="0" x2="1" y2="1">
      <stop offset="0" stop-color="{$c['ringTop']}"/><stop offset="1" stop-color="{$c['ringBottom']}"/>
    </linearGradient>
    <linearGradient id="{$id}-orange" x1="0" y1="1" x2="1" y2="0">
      <stop offset="0" stop-color="#f05a00"/><stop offset="1" stop-color="#ff9a2e"/>
    </linearGradient>
    <clipPath id="{$id}-caps"><rect x="280" y="75" width="440" height="75"/></clipPath>
    <clipPath id="{$id}-base"><rect x="280" y="0" width="560" height="150"/></clipPath>
  </defs>
  <circle cx="181" cy="147" r="73" fill="none" stroke="url(#{$id}-ring)" stroke-width="29"/>
  <rect x="172" y="44" width="18" height="16" rx="4" fill="url(#{$id}-ring)"/>
  <g fill="url(#{$id}-ring)">
    <rect x="168" y="157" width="9" height="28" rx="2"/>
    <rect x="184" y="142" width="9" height="43" rx="2"/>
    <rect x="200" y="127" width="9" height="58" rx="2"/>
  </g>
  <line x1="92" y1="234" x2="274" y2="68" stroke="url(#{$id}-orange)" stroke-width="21"/>
  <g fill="none" stroke="url(#{$id}-blue)" stroke-width="22" clip-path="url(#{$id}-caps)">
    <ellipse cx="337" cy="112.5" rx="37" ry="26.5"/>
    <path d="M409 160V86h32a20.5 20.5 0 0 1 0 41h-32M431 121l44 41"/>
    <path d="M476 64l44 48 44-48M520 106v56"/>
    <path d="M578 64l124 98"/>
  </g>
  <g clip-path="url(#{$id}-base)">
    <line x1="580" y1="162" x2="764" y2="61" stroke="url(#{$id}-orange)" stroke-width="20"/>
  </g>
  <polygon points="796,43 750,41 774,84" fill="#ff8a24"/>
  <text x="290" y="213" font-family="'Manrope',Arial,sans-serif" font-weight="700" font-size="44" textLength="490" lengthAdjust="spacingAndGlyphs" fill="{$c['sub']}">Smart Business Solutions</text>
  <text x="292" y="246" font-family="'Manrope',Arial,sans-serif" font-weight="600" font-size="15.5" textLength="478" lengthAdjust="spacing" fill="{$c['tag']}">PEOPLE <tspan fill="{$c['sep']}">|</tspan> TECHNOLOGY <tspan fill="{$c['sep']}">|</tspan> <tspan fill="{$c['accent']}">GROWTH</tspan></text>
</svg>
SVG;
}

function partner_logo(string $name): string
{
    switch ($name) {
        case 'orange':
            return <<<'SVG'
<svg class="partner-logo partner-logo--orange" viewBox="0 0 80 80" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Orange">
  <rect width="80" height="80" fill="#ff7900"/>
  <text x="7" y="71" font-family="Arial,Helvetica,sans-serif" font-weight="700" font-size="17.5" fill="#fff">orange</text>
  <text x="66" y="62" font-family="Arial,Helvetica,sans-serif" font-size="5" fill="#fff">™</text>
</svg>
SVG;
        case 'umniah':
            return <<<'SVG'
<svg class="partner-logo partner-logo--umniah" viewBox="0 0 140 52" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Umniah">
  <circle cx="113" cy="13" r="7.5" fill="#8cbf3f"/>
  <circle cx="128" cy="6.5" r="6.5" fill="#a6cc4c"/>
  <text x="0" y="47" font-family="'Manrope',Arial,sans-serif" font-weight="800" font-size="37" letter-spacing="-1" textLength="138" lengthAdjust="spacingAndGlyphs" fill="#3b414f">umniah</text>
</svg>
SVG;
        case 'zain':
            return <<<'SVG'
<svg class="partner-logo partner-logo--zain" viewBox="0 0 178 64" xmlns="http://www.w3.org/2000/svg" role="img" aria-label="Zain">
  <defs>
    <linearGradient id="zain-grad" x1="0" y1="1" x2="1" y2="0">
      <stop offset="0" stop-color="#6b2b8f"/><stop offset=".55" stop-color="#2d58c8"/><stop offset="1" stop-color="#25c2c6"/>
    </linearGradient>
  </defs>
  <g fill="none" stroke="url(#zain-grad)" stroke-linecap="round" transform="scale(1.17)">
    <path d="M9.9 39.5A22 22 0 1 1 18 47.1" stroke-width="4.6"/>
    <path d="M16 35.5A15 15 0 1 1 22.6 41" stroke-width="4"/>
    <path d="M22.5 32A8 8 0 1 1 26 35" stroke-width="3.6"/>
    <path d="M18 47.1C12 52 6 54 1.5 54" stroke-width="3.4"/>
    <path d="M22.6 41C17 47.5 10 50 4 49.5" stroke-width="2.6"/>
  </g>
  <text x="66" y="50" font-family="'Manrope',Arial,sans-serif" font-weight="600" font-size="50" textLength="110" lengthAdjust="spacingAndGlyphs" fill="#22bfc6">zain</text>
</svg>
SVG;
    }
    return '';
}
