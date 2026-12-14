<?php
declare(strict_types=1);

// Instabox SDK utility: make_context

require_once __DIR__ . '/../core/Context.php';

class InstaboxMakeContext
{
    /**
     * @param array<string, mixed> $ctxmap
     * @param ?InstaboxContext $basectx
     * @return InstaboxContext
     */
    public static function call(array $ctxmap, ?InstaboxContext $basectx): InstaboxContext
    {
        return new InstaboxContext($ctxmap, $basectx);
    }
}
