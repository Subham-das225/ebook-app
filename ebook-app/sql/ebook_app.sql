CREATE DATABASE IF NOT EXISTS ebook_app CHARACTER SET utf8mb4;
USE ebook_app;

CREATE TABLE IF NOT EXISTS `user` (
  id        INT AUTO_INCREMENT PRIMARY KEY,
  name      VARCHAR(100) NOT NULL,
  email     VARCHAR(150) NOT NULL UNIQUE,
  phno      VARCHAR(20),
  password  VARCHAR(100) NOT NULL,
  address   VARCHAR(255),
  landmark  VARCHAR(100),
  city      VARCHAR(100),
  state     VARCHAR(100),
  pincode   VARCHAR(10)
);

CREATE TABLE IF NOT EXISTS book_dtls (
  bookId       INT AUTO_INCREMENT PRIMARY KEY,
  bookName     VARCHAR(200) NOT NULL,
  author       VARCHAR(150) NOT NULL,
  price        VARCHAR(20)  NOT NULL,
  bookCategory VARCHAR(20)  NOT NULL,   -- 'New' or 'Old'
  status       VARCHAR(20)  NOT NULL,   -- 'Active' or 'Inactive'
  photo        VARCHAR(255),
  user_email   VARCHAR(150)             -- 'admin' for new books, seller's email for old books
);

CREATE TABLE IF NOT EXISTS cart (
  cid         INT AUTO_INCREMENT PRIMARY KEY,
  bid         INT NOT NULL,
  uid         INT NOT NULL,
  bookName    VARCHAR(200),
  author      VARCHAR(150),
  price       DOUBLE,
  total_price DOUBLE
);

CREATE TABLE IF NOT EXISTS book_order (
  id         INT AUTO_INCREMENT PRIMARY KEY,
  order_id   VARCHAR(50),
  user_name  VARCHAR(100),
  email      VARCHAR(150),
  phno       VARCHAR(20),
  address    VARCHAR(500),
  book_name  VARCHAR(200),
  author     VARCHAR(150),
  price      VARCHAR(20),
  payment    VARCHAR(50)
);
