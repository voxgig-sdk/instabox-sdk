<?php
declare(strict_types=1);

// Instabox SDK utility: multipart codec

require_once __DIR__ . '/../Binary.php';

class InstaboxMultipartCodec
{
    public const MEDIA = 'multipart/form-data';
    public const OCTET = 'application/octet-stream';

    /**
     * @param InstaboxContext $ctx
     * @return string
     */
    public static function boundary(InstaboxContext $ctx): string
    {
        return bin2hex(random_bytes(16));
    }

    // Inside a quoted header parameter nothing may end the quote or the line.
    /**
     * @param string $text
     * @return string
     */
    public static function quoted(string $text): string
    {
        return strtr($text, ['\\' => '%5C', '"' => '%22', "\r" => '%0D', "\n" => '%0A']);
    }

    // A local path never leaves: only its last segment, and nothing for an empty one.
    /**
     * @param mixed $name
     * @return ?string
     */
    public static function baseName(mixed $name): ?string
    {
        if (!is_string($name)) {
            return null;
        }
        $parts = preg_split('/[\\\\\/]/', $name);
        $base = (string)end($parts);
        return '' === $base ? null : $base;
    }

    private static function filePart(InstaboxContext $ctx, string $name, array $field, mixed $value): array|InstaboxError
    {
        $content = $value;
        $filename = null;
        $type = null;
        if (InstaboxBinaryUtility::isSource($value)) {
            $content = $value instanceof InstaboxBinarySource ? $value->data : $value;
            $filename = self::baseName($value->name);
            $type = $value->type;
        }
        if (InstaboxBinaryUtility::isStream($content)) {
            return $ctx->make_error('binary_feature_inactive', "The multipart field \"{$name}\" holds a " .
                'stream, which needs the binary feature: pass bytes, a Blob or a source.');
        }
        return [
            'name' => $name,
            'filename' => $filename,
            'type' => $type ?? $field['media'] ?? self::OCTET,
            'content' => InstaboxBinaryUtility::isSource($content) ? $content :
                InstaboxBinaryUtility::toBytes($content),
        ];
    }

    private static function textPart(string $name, array $field, mixed $value): array
    {
        return ['name' => $name, 'filename' => null, 'type' => $field['media'] ?? null,
            'content' => InstaboxBinaryUtility::toBytes($value)];
    }

    /**
     * @param InstaboxContext $ctx
     * @param mixed $data
     * @param array<string, mixed> $lifted
     * @return array{type: string, body: string}|InstaboxError
     */
    public static function encode(InstaboxContext $ctx, mixed $data, array $lifted): array|InstaboxError
    {
        $body = \Voxgig\Struct\Struct::getprop($ctx->point, 'body');
        $boundary = (string)($ctx->utility->multipart_boundary)($ctx);
        $out = [];

        foreach (InstaboxBinaryUtility::bodyItems($body, $data, $lifted) as $item) {
            $part = $item['binary']
                ? self::filePart($ctx, $item['name'], $item['field'], $item['value'])
                : self::textPart($item['name'], $item['field'], $item['value']);
            if ($part instanceof InstaboxError) {
                return $part;
            }
            if (is_string($part['type']) && 1 === preg_match('/[\r\n]/', $part['type'])) {
                return $ctx->make_error('binary_source_refused',
                    "The media type of the multipart field \"{$item['name']}\" contains a line break.");
            }
            $out[] = "--{$boundary}\r\nContent-Disposition: form-data; name=\"" . self::quoted($part['name']) . '"' .
                (null === $part['filename'] ? '' : '; filename="' . self::quoted($part['filename']) . '"') . "\r\n" .
                (null === $part['type'] ? '' : "Content-Type: {$part['type']}\r\n") . "\r\n";
            $out[] = $part['content'];
            $out[] = "\r\n";
        }
        $out[] = "--{$boundary}--\r\n";

        $media = \Voxgig\Struct\Struct::getprop($body, 'media');
        $declared = is_string($media) ? trim(explode(';', $media)[0]) : '';
        $type = ('' === $declared ? self::MEDIA : $declared) . '; boundary=' . $boundary;
        foreach ($out as $chunk) {
            if (InstaboxBinaryUtility::isSource($chunk)) {
                return ['type' => $type, 'body' => new InstaboxBodyPlan($out, $type)];
            }
        }
        return ['type' => $type, 'body' => implode('', $out)];
    }
}
