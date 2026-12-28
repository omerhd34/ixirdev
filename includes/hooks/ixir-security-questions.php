<?php

if (!defined('WHMCS')) {
    die('This file cannot be accessed directly');
}

function ixir_desired_security_questions()
{
    return [
        'En Sevdiğiniz Kahraman?',
        'İlkokul Öğretmeniniz?',
        'En Sevdiğiniz SQL Sorgusu?',
    ];
}

function ixir_security_question_key($text)
{
    $text = html_entity_decode(trim((string) $text), ENT_QUOTES, 'UTF-8');
    return mb_strtolower(strtr($text, ['İ' => 'i', 'I' => 'ı']), 'UTF-8');
}

function ixir_ensure_security_questions()
{
    $desired = ixir_desired_security_questions();
    $byText = [];

    try {
        $rows = \WHMCS\Database\Capsule::table('tbladminsecurityquestions')->orderBy('id')->get();
        foreach ($rows as $row) {
            $text = function_exists('decrypt') ? decrypt($row->question) : $row->question;
            $key = ixir_security_question_key($text);
            if ($key !== '' && !isset($byText[$key])) {
                $byText[$key] = (int) $row->id;
            }
        }
    } catch (\Throwable $e) {
        return [];
    }

    foreach ($desired as $text) {
        $key = ixir_security_question_key($text);
        if (isset($byText[$key])) {
            continue;
        }
        try {
            $payload = function_exists('encrypt') ? encrypt($text) : $text;
            $id = (int) \WHMCS\Database\Capsule::table('tbladminsecurityquestions')->insertGetId([
                'question' => $payload,
            ]);
            if ($id > 0) {
                $byText[$key] = $id;
            }
        } catch (\Throwable $e) {
        }
    }

    $questions = [];
    foreach ($desired as $text) {
        $key = ixir_security_question_key($text);
        if (!isset($byText[$key])) {
            continue;
        }
        $questions[] = [
            'id' => $byText[$key],
            'question' => $text,
        ];
    }

    return $questions;
}

add_hook('ClientAreaPageRegister', 1, function ($vars) {
    $questions = ixir_ensure_security_questions();
    if (!$questions) {
        return [];
    }
    return [
        'securityquestions' => $questions,
    ];
});
