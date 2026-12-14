FROM amazonlinux:latest
RUN yum install -y httpd
COPY fintech-app/index.html /var/www/html/
WORKDIR /opt
EXPOSE 80
CMD ["/usr/sbin/httpd", "-D", "FOREGROUND"]

