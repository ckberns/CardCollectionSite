CREATE DATABASE IF NOT EXISTS card_catalogue;
USE card_catalogue;

-- Reference table for specific TCGs (MTG, Pokemon, Yu-Gi-Oh!)
CREATE TABLE games (
    game_id INT AUTO_INCREMENT PRIMARY KEY,
    game_name VARCHAR(50) NOT NULL UNIQUE
);

-- Reference table for card sets (linked to specific game)
CREATE TABLE sets (
    set_id INT AUTO_INCREMENT PRIMARY KEY,
    game_id INT,
    set_name VARCHAR(100) NOT NULL,
    release_date DATE,
    FOREIGN KEY (game_id) REFERENCES games(game_id) ON DELETE CASCADE
);

-- Reference table for rarity levels
CREATE TABLE rarities (
    rarity_id INT AUTO_INCREMENT PRIMARY KEY,
    rarity_name VARCHAR(50) NOT NULL UNIQUE
);

-- Main cards table
CREATE TABLE cards (
    card_id INT AUTO_INCREMENT PRIMARY KEY,
    card_name VARCHAR(100) NOT NULL,
    set_id INT,
    rarity_id INT,
    collector_number VARCHAR(20), 
    card_type VARCHAR(50),        
    primary_element VARCHAR(50),      
    resource_cost VARCHAR(50),      
    card_text TEXT,
    image_url VARCHAR(255),
    FOREIGN KEY (set_id) REFERENCES sets(set_id) ON DELETE CASCADE,
    FOREIGN KEY (rarity_id) REFERENCES rarities(rarity_id),
    INDEX (card_name)
);

-- Price history of card 
CREATE TABLE price_history (
    price_id INT AUTO_INCREMENT PRIMARY KEY,
    card_id INT,
    is_foil BOOLEAN DEFAULT FALSE,
    price DECIMAL(10, 2) NOT NULL,
    recorded_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (card_id) REFERENCES cards(card_id) ON DELETE CASCADE
);

-- Inventory management
CREATE TABLE inventory (
    inventory_id INT AUTO_INCREMENT PRIMARY KEY,
    card_id INT,
    quantity INT DEFAULT 0,
    is_foil BOOLEAN DEFAULT FALSE,
    card_condition ENUM('Mint', 'Near Mint', 'Played', 'Damaged') DEFAULT 'Near Mint',
    FOREIGN KEY (card_id)
        REFERENCES cards (card_id)
        ON DELETE CASCADE
);