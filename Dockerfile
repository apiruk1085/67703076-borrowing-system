FROM php:8.2-apache

# อัปเดตและติดตั้งเครื่องมือที่จำเป็น
RUN apt-get update && apt-get upgrade -y
RUN docker-php-ext-install mysqli pdo pdo_mysql

# เปิดการใช้งาน mod_rewrite สำหรับ URL
RUN a2enmod rewrite

# ตั้งค่าสิทธิ์โฟลเดอร์ (ถ้าจำเป็น)
RUN chown -R www-data:www-data /var/www/html
