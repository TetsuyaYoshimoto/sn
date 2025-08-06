# 脆弱性検知テスト用の軽量Linuxサーバー（Alpine Linux）
FROM alpine:3.18

# 基本パッケージと脆弱性のあるサービスをインストール
RUN apk add --no-cache \
    openssh \
    apache2 \
    mariadb \
    mariadb-client \
    vsftpd \
    busybox-extras \
    curl \
    wget \
    vim \
    sudo \
    php82 \
    php82-apache2 \
    shadow

# SSH設定
RUN ssh-keygen -A
RUN echo 'root:vulnerable123' | chpasswd
RUN sed -i 's/#PermitRootLogin prohibit-password/PermitRootLogin yes/' /etc/ssh/sshd_config
RUN sed -i 's/#PasswordAuthentication yes/PasswordAuthentication yes/' /etc/ssh/sshd_config

# Discovery用ユーザー作成
RUN adduser -D -s /bin/ash discovery && \
    echo 'discovery:discovery123' | chpasswd && \
    addgroup discovery wheel && \
    echo '%wheel ALL=(ALL) NOPASSWD: ALL' >> /etc/sudoers

# Apache設定（脆弱性のある古いバージョンをシミュレート）
RUN echo "ServerTokens Full" >> /etc/apache2/httpd.conf
RUN echo "ServerSignature On" >> /etc/apache2/httpd.conf
RUN echo "LoadModule php_module modules/mod_php82.so" >> /etc/apache2/httpd.conf
RUN echo "AddType application/x-httpd-php .php" >> /etc/apache2/httpd.conf

# MariaDB設定
RUN mkdir -p /run/mysqld && chown mysql:mysql /run/mysqld
RUN mysql_install_db --user=mysql --datadir=/var/lib/mysql

# FTP設定
RUN echo "discovery" >> /etc/vsftpd.userlist
RUN sed -i 's/#write_enable=YES/write_enable=YES/' /etc/vsftpd/vsftpd.conf
RUN sed -i 's/anonymous_enable=YES/anonymous_enable=NO/' /etc/vsftpd/vsftpd.conf

# Telnet設定（busybox-extrasに含まれる）
RUN echo "telnet stream tcp nowait root /usr/sbin/telnetd telnetd" > /etc/inetd.conf

# 脆弱性のあるWebページを作成
RUN mkdir -p /var/www/html/vulnerable
COPY vulnerable-app.php /var/www/html/vulnerable/
COPY index.html /var/www/html/

# ポート開放
EXPOSE 22 80 21 23 3306

# 起動スクリプト
COPY start-services.sh /start-services.sh
RUN chmod +x /start-services.sh

# サービス起動
CMD ["/start-services.sh"]