
DROP DATABASE IF EXISTS skillnest
 
CREATE DATABASE skillnest

USE skillnest

CREATE TABLE categories (
    id INT AUTO_INTCREMNT PRIMARY KEY NOT NULL ,
    name VARCHAR(100) NOT NULL UNIQUE ,
    description  TEXT NULL ,
    created_at DATE DEFAULT (CURRENT_DATE)
);
