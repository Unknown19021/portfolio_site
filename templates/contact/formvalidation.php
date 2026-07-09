<?php
# PHPでバリデーションとフォームの確認用ページを作る。

$errors = [];
$jobs = []; #ここは後で決める予定
$job_types = [];

function esc_html(string $str): string
{
    return htmlspecialchars($str, ENT_QUOTES, 'UTF-8');
}

if (isset($_POST) && ($_POST)) {
    $name = $_POST['name'];
    $job = $_POST['job'];
    $company = $_POST['company'];
    $email = $_POST['email'];
    $subject = $_POST['subject'];
    $message = $_POST['message'];

    if (trim($name) === '') {
        $errors[] = '名前を入力してください。';
    }
    if (trim($job) === '') {
        $errors[] = '職業を選択してください。';
    } else {
        if (!in_array($job, $jobs)) {
            $errors[] = '不正な職業が選択されました。';
        }
    }

    if (trim($email) === '') {
        $errors[] = 'メールアドレスを入力してください。';
    } else {
        if (!filter_var($email, FILTER_VALIDATE_EMAIL, FILTER_FLAG_EMAIL_UNICODE)) {
            $errors[] = 'メールアドレスの形式が正しくありません。';
        }
    }

    if (trim($subject) === '') {
        $errors[] = '件名が入力されていません。';
    }
    if (trim($message) === '') {
        $errors[] = '内容が入力されていません。';
    }

    if (count($errors) === 0) {
        $name = esc_html($name);
        $company = esc_html($company);
        $email = esc_html($email);
        $subject = esc_html($subject);
        $message = nl2br(esc_html($message));
    }
}
