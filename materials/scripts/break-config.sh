#!/bin/bash
# 練習用：Web サーバー（httpd）の設定ファイルに、書き間違いを1つ入れて、再起動する。
# 「ポート番号の行を直そうとして、名前を打ち間違えた」という場面を作る。
# web01 で、中身を読んでから bash で実行する（sudo のパスワードを聞かれる）。
sudo sed -i 's/^Listen 80$/Lisen 80/' /etc/httpd/conf/httpd.conf
sudo systemctl restart httpd 2>/dev/null
echo "Web サーバーの設定を変えて、再起動しました。"
