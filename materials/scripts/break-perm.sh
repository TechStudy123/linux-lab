#!/bin/bash
# 練習用：Web サーバー（httpd）を、別の2つの形で困らせる。
#   1. トップページのファイルの権限を、持ち主（root）しか読めない形にする
#   2. 古い記録のつもりの大きなファイル（1GB）を、/var/tmp に置く
# web01 で、中身を読んでから bash で実行する（sudo のパスワードを聞かれる）。
sudo chmod 600 /var/www/html/index.html
sudo fallocate -l 1G /var/tmp/old-debug.log
echo "Web サーバーのファイルを変えました。"
