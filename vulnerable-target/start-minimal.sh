#!/bin/sh

# SSH起動
/usr/sbin/sshd -D &

# Telnet起動
inetd &

# 軽量Webサーバー起動（busybox httpd）
httpd -f -p 80 -h /var/www/html &

# ログ出力
echo "=== Ultra-Lightweight Alpine Target Server Started ==="
echo "SSH: Port 22 (root/vulnerable123, discovery/discovery123)"
echo "HTTP: Port 80 (busybox httpd)"
echo "Telnet: Port 23"
echo "Image Size: ~10MB (Alpine Linux minimal)"
echo "====================================="

# コンテナを起動状態に保つ
sleep infinity