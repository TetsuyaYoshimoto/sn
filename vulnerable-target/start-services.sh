#!/bin/sh

# MariaDB起動
mysqld_safe --user=mysql --datadir=/var/lib/mysql &
sleep 5

# Discovery用DBユーザー作成
mysql -u root -e "CREATE USER 'discovery'@'%' IDENTIFIED BY 'discovery123';" 2>/dev/null || true
mysql -u root -e "GRANT ALL PRIVILEGES ON *.* TO 'discovery'@'%';" 2>/dev/null || true
mysql -u root -e "FLUSH PRIVILEGES;" 2>/dev/null || true

# Apache起動
httpd -D FOREGROUND &

# SSH起動
/usr/sbin/sshd -D &

# FTP起動
vsftpd /etc/vsftpd/vsftpd.conf &

# Telnet起動
inetd &

# ログ出力
echo "=== Alpine Vulnerable Target Server Started ==="
echo "SSH: Port 22 (root/vulnerable123, discovery/discovery123)"
echo "HTTP: Port 80"
echo "FTP: Port 21 (discovery/discovery123)"
echo "Telnet: Port 23"
echo "MariaDB: Port 3306 (discovery/discovery123)"
echo "Container Size: $(du -sh / 2>/dev/null | cut -f1) (Alpine Linux)"
echo "====================================="

# コンテナを起動状態に保つ
tail -f /var/log/apache2/access.log 2>/dev/null || sleep infinity