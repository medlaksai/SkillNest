
DROP DATABASE IF EXISTS skillnest;
 
CREATE DATABASE skillnest;

USE skillnest;

CREATE TABLE categories (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description TEXT NULL,
    created_at DATE DEFAULT (CURRENT_DATE)
);
CREATE TABLE courses (
    id INT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(200) NOT NULL UNIQUE,
    short_description TEXT NOT NULL,
    trainer VARCHAR(200) NOT NULL,
    level enum('beginner', 'intermediate' , 'advanced') NOT NULL,
    language enum('ar','fr','en') DEFAULT 'fr',
    duration INT NOT NULL,
    price DECIMAL(10,2) DEFAULT 0,
    rating DECIMAL (1,0) CHECK (rating BETWEEN 1 AND 5),
    subscribers INT DEFAULT 0,
    status enum('published','draft') DEFAULT 'draft', 
    published_at DATETIME,
    categories_id INT,
    FOREIGN KEY (categories_id) 
    REFERENCES categories(id) 
);