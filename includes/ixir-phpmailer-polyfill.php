<?php

namespace PHPMailer\PHPMailer;

if (!\function_exists(__NAMESPACE__ . '\\escapeshellcmd')) {
    function escapeshellcmd($command)
    {
        if (\function_exists('\\escapeshellcmd')) {
            return \escapeshellcmd($command);
        }

        return \str_replace(["\0", "\r", "\n"], '', (string) $command);
    }
}

if (!\function_exists(__NAMESPACE__ . '\\escapeshellarg')) {
    function escapeshellarg($arg)
    {
        if (\function_exists('\\escapeshellarg')) {
            return \escapeshellarg($arg);
        }

        return "'" . \str_replace("'", "'\\''", (string) $arg) . "'";
    }
}

if (!\function_exists(__NAMESPACE__ . '\\mail')) {
    function mail($to, $subject, $message, $additional_headers = '', $additional_params = '')
    {
        if (\function_exists('\\mail')) {
            return \mail($to, $subject, $message, $additional_headers, $additional_params);
        }

        if (\defined('ROOTDIR')) {
            $log = \rtrim((string) ROOTDIR, '/\\') . DIRECTORY_SEPARATOR . 'ixir-mail-fallback.log';
            @\file_put_contents(
                $log,
                '[' . \date('c') . "] mail() disabled; skipped email to {$to} / {$subject}\n",
                FILE_APPEND
            );
        }

        return true;
    }
}

if (!\function_exists(__NAMESPACE__ . '\\popen')) {
    function popen($command, $mode)
    {
        if (\function_exists('\\popen')) {
            return \popen($command, $mode);
        }

        return false;
    }
}
