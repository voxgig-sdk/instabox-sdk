<?php
declare(strict_types=1);

// Instabox SDK utility: result_headers

class InstaboxResultHeaders
{
    /**
     * @param InstaboxContext $ctx
     * @return ?InstaboxResult
     */
    public static function call(InstaboxContext $ctx): ?InstaboxResult
    {
        $response = $ctx->response;
        $result = $ctx->result;
        if ($result) {
            if ($response && is_array($response->headers)) {
                $result->headers = $response->headers;
            } else {
                $result->headers = [];
            }
        }
        return $result;
    }
}
