<?php
declare(strict_types=1);

// Instabox SDK utility: prepare_path

class InstaboxPreparePath
{
    /**
     * @param InstaboxContext $ctx
     * @return string
     */
    public static function call(InstaboxContext $ctx): string
    {
        $point = $ctx->point;
        $parts = [];
        if ($point) {
            $p = \Voxgig\Struct\Struct::getprop($point, 'parts');
            if (is_array($p)) {
                $parts = $p;
            }
        }
        return \Voxgig\Struct\Struct::join($parts, '/', true);
    }
}
