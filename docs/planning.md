# 概要
ポートフォリオサイトを作っていくにあたり、どのようなページ構成にしていくかを考える。

# フレームワーク
FlaskかDjangoを使用する予定。<br>
どちらもPythonで書かれているため、学習コストが低い。<br>
セキュリティとか管理面でいえばDjangoがいいらしいのでそちらにしようと検討中。<br>
フォームにPHPを利用して受け取りを担当することもできる。PHPの勉強にはある程度なるかも？

# ハードの検討
基本的にはVPSを立てて運用したい。<br>
でもAWSとかGCPも気になる。
RAMとCPUのスペックを考える必要がありそう。<br>
<br>
IaaSは少し値段が高い。AWS EC2とかGoogle CEは月額数千円から数万円程度かかる。<br>
リージョンの問題もある。場所によっては遅延が大きくなったりする可能性がある。<br>

# ソフトウェア / ミドルウェア
基本はLAMP (Linux + Nginx + MySQL + PHP(Python))で構築予定。
- OS: UbuntuまたはAlma Linux / Rocky Linux
- フレームワーク: Python (Django) + PHP
- Web: Nginx + Gunicorn + PHP-FPM
- DB: MySQL(MariaDB) または PostgreSQL(ポスグレは慣れてないからMySQLの方がいいかも？)
- 死活監視: Zabbix (別途サーバーが必要？)

# セキュリティ対策
CloudflareのDDoS対策を検討。無料版で機能は足りる？<br>
Let's EncryptでSSL証明書を取得してHTTPS化する予定。<br>
(もう少し予算があればドメイン認証の証明書もいいけど...今回は無料で十分)

## 問い合わせフォームのセキュリティ:
- CSRF対策: DjangoのCSRF保護機能を利用する。
- reCAPTCHA: reCAPTCHAなどのサービスを利用して、スパムやボットを防ぐ。
- 入力のサニタイジング: htmlspecialcharsやプレースホルダーの使用。

## Adminサイト
- 2段階認証必須化。 : Django-allauth[mfa]で2段階認証を実装したい。
- IP制限: 管理者ページへのアクセスを特定のIPアドレスからのみに制限する。実装はnginxの設定で行う予定。

# ページ構成
ページ構成は以下の予定。

- トップページ (Index)
自己紹介などのページ。
- プロジェクトページ (Projects)
これまでに行ってきたプロジェクトを紹介するページ。
- ブログページ (releases)
技術的な内容や、プロジェクトの進捗などを発信するページ。
- お問い合わせページ (Contact) 
お問い合わせフォームなどを設置するページ。
- Adminページ (Admin)
管理者用のページ。プロジェクトの追加やブログの投稿などを行うためのページ。(Contactのデータ受け取りもこちらで行う予定)