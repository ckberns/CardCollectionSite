USE mtg_db;

CREATE TABLE IF NOT EXISTS cards (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    card_type VARCHAR(50),
    set_name VARCHAR(100),
    artist VARCHAR(100),
    card_condition VARCHAR(20),
    market_value DECIMAL(10, 2),
    image_url VARCHAR(255)
);

CREATE TABLE IF NOT EXISTS users (
    id INT PRIMARY KEY AUTO_INCREMENT,
    username VARCHAR(50) UNIQUE NOT NULL,
    password VARCHAR(100) NOT NULL
);

INSERT INTO users (username, password) 
VALUES ('admin', 'password123');
