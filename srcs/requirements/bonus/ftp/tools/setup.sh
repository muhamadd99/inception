#!/bin/sh

if ! id "$FTP_USER" >/dev/null 2>&1; then
    adduser --uid 1000 --disabled-password --gecos "" --home /var/www/wordpress --ingroup www-data "$FTP_USER"
    # adduser "$FTP_USER" www-data
    echo "$FTP_USER:$FTP_PWD" | chpasswd
fi

#allow group because wordpress and ftp need to modify
mkdir -p /var/www/wordpress
chown -R "$FTP_USER:www-data" /var/www/wordpress
chmod -R 775 /var/www/wordpress #if cannot just set 777

#vsftpg need empty folder
mkdir -p /var/run/vsftpd/empty

#add user to allowed list
echo "$FTP_USER" > /etc/vsftpd.userlist

touch /var/log/vsftpd.log
chown "$FTP_USER:$FTP_USER" /var/log/vsftpd.log

echo "FTP Server starting for user: $FTP_USER..."
exec /usr/sbin/vsftpd /etc/vsftpd.conf