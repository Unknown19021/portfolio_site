echo 'セットアップコンソールへようこそ！'
echo 'このスクリプトでは、必要な依存関係のインストールと初期設定を行います。'

echo 'まず、言語の選択です。英語または日本語を選択してください。'
echo 'Which language do you want to use, English or Japanese?'
echo '1. 英語 (English)'
echo '2. 日本語 (Japanese)'
read -rp '選択してください (1 または 2): ' lang_choice

if [ "$lang_choice" -eq 1 ]; then
    echo 'You have selected English.'
    # Set language to English
    export LANG=en_US.UTF-8
elif [ "$lang_choice" -eq 2 ]; then
    echo '日本語が選択されました。'
    # Set language to Japanese
    export LANG=ja_JP.UTF-8
else
    echo '無効な選択です。デフォルトの言語 (英語) を使用します。'
    echo 'Invalid selection. Defaulting to English.'
    export LANG=en_US.UTF-8
fi

if [ "$lang_choice" -eq 1 ]; then
    echo 'If you use Ubuntu, Please y to can automatically start the installation.'
    read -rp 'If you want to start, please enter y, if you want to skip, please enter n. (y/n): ' continue_choice
else
    echo 'Ubuntuを使用している場合、yで自動的にインストールを開始します。'
    read -rp '開始したい場合はyを、スキップしたい場合はnを入力してください。 (y/n): ' continue_choice
fi

if [ "$continue_choice" != "y" ]; then
    if [ "$lang_choice" -eq 1 ]; then
        echo 'Skipping installation. Please install the required packages manually.'
    else
        echo 'インストールをスキップします。必要なパッケージを手動でインストールしてください。'
    fi
else
    if [ "$lang_choice" -eq 1 ]; then
        echo 'Starting installation... Please take a while.'
    else
        echo 'インストールを開始します... しばらくお待ちください。これには時間がかかる場合があります。'
    fi

    # Ubuntuの場合、apt-getを使って必要なパッケージをインストール
    sudo apt update
    sudo apt install -y python3 python3-pip git nginx mysql-server python3-is-python python3-venv php-fpm
fi

# requirementより、pipを使ってパッケージをまとめてインストール
if [ -f requirements.txt ] && [ "$lang_choice" -eq 1 ]; then
    pip install -r requirements.txt
else
    if [ -f requirements.txt ] && [ "$lang_choice" -eq 2 ]; then
        pip install -r requirements.txt
    else
        if [ ! -f requirements.txt ]; then
            if [ "$lang_choice" -eq 1 ]; then
                echo 'requirements.txt is not found. please ensure it is in the current directory.'
            else
                echo 'requirements.txt が見つかりません。現在のディレクトリに存在することを確認してください。'
                exit 1
            fi
        fi
    fi
fi

