#!/bin/bash
# logview を入れる：ログの最後の20行を見やすく出す、小さな道具
mkdir -p ~/bin
cat > ~/bin/logview <<'EOS'
#!/bin/bash
# 使い方: logview ファイル名
tail -n 20 "$1"
EOS
chmod 755 ~/bin/logview
echo "logview を ~/bin に入れました"
