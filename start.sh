#!/bin/sh

# ---------------- WEB ----------------
sed -i 's/Listen 80/Listen 0.0.0.0:80/' /etc/apache2/httpd.conf
echo "Listen 0.0.0.0:9090" >> /etc/apache2/httpd.conf
httpd

# ---------------- FTP FIX ----------------
mkdir -p /var/run/vsftpd/empty
chmod 755 /var/run/vsftpd/empty

cat <<EOF > /etc/vsftpd/vsftpd.conf
listen=YES
listen_ipv6=NO
background=NO
anonymous_enable=YES
local_enable=NO
write_enable=NO
anon_root=/home/ftpuser
secure_chroot_dir=/var/run/vsftpd/empty
seccomp_sandbox=NO
pam_service_name=vsftpd
EOF

vsftpd /etc/vsftpd/vsftpd.conf &

# ---------------- SSH BANNER ----------------
while true; do
  echo "SSH-2.0-OpenSSH_5.1 Legacy admin interface" | nc -l -p 22 -q 1
done &

# ---------------- FAKE VULN SERVICE ----------------
while true; do
printf "HTTP/1.1 200 OK\r\nServer: Apache/2.2.3 (Outdated)\r\nX-Vuln: Potential misconfiguration detected\r\nContent-Length: 2\r\n\r\nOK" | nc -l -p 2222 -q 1
done

wait
