FROM alpine:3.19

# Install services
RUN apk add --no-cache \
    busybox-extras \
    vsftpd \
    openssh \
    apache2 \
    netcat-openbsd

# Setup web
RUN mkdir -p /var/www/localhost/htdocs
COPY www/ /var/www/localhost/htdocs/

# FTP setup
RUN adduser -D ftpuser && \
    echo "Welcome to training FTP" > /home/ftpuser/hint.txt && \
    chmod -R 755 /home/ftpuser

# Fake SSH Banner
RUN echo "Legacy admin interface - do not expose" > /etc/issue

# Startup script
COPY start.sh /start.sh
RUN chmod +x /start.sh

EXPOSE 21 22 80 9090 2222

CMD ["/start.sh"]
