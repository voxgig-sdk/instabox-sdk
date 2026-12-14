<?php
declare(strict_types=1);

// Instabox SDK utility: the body codecs this model's points use; generated per model.
require_once __DIR__ . '/RawCodec.php';

class InstaboxCodec
{
    public static function all(): array
    {
        return [
            'raw' => [InstaboxRawCodec::class, 'read'],
        ];
    }
}
