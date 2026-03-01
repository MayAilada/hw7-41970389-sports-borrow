# ใช้ PHP 8.2 พร้อม Apache
FROM php:8.2-apache
# ติดตั้ง Extension PDO และ MySQLi ให้พร้อมใช้งาน
RUN apt-get update && docker-php-ext-install pdo pdo_mysql mysqli
# เปิดใช้งาน mod_rewrite
RUN a2enmod rewrite
volumes:
  db_data:
sports-borrowing-system/
│
├── docker/
│   ├── Dockerfile
│   └── docker-compose.yml
│
├── config/
│   └── database.php
│
├── app/
│   ├── controllers/
│   │   ├── auth_controller.php
│   │   ├── equipment_controller.php
│   │   └── borrowing_controller.php
│   │
│   ├── models/
│   │   ├── User.php
│   │   ├── Equipment.php
│   │   └── Borrowing.php
│   │
│   └── helpers/
│       └── response.php
│
├── public/
│   ├── index.php
│   ├── dashboard.php
│   ├── assets/
│   │   ├── js/
│   │   └── css/
│
└── routes.php