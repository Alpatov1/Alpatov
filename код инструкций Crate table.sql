-- Таблица-справочник: виды предметов
CREATE TABLE IF NOT EXISTS item_types (
    item_type_id SERIAL PRIMARY KEY,
    type_name VARCHAR(80) NOT NULL UNIQUE,
    collection VARCHAR(100) NOT NULL,
    is_clothing BOOLEAN NOT NULL DEFAULT FALSE,
    is_additional_content BOOLEAN NOT NULL DEFAULT FALSE,
    drop_probability NUMERIC(5,2) NOT NULL
        CHECK (drop_probability >= 0 AND drop_probability <= 100)
);

-- Основная таблица: предметы
CREATE TABLE IF NOT EXISTS items (
    item_id SERIAL PRIMARY KEY,
    item_name VARCHAR(100) NOT NULL,
    characteristic TEXT NOT NULL,
    item_type_id INTEGER NOT NULL,
    rarity VARCHAR(30) NOT NULL
        CHECK (rarity IN ('Обычный', 'Необычный', 'Редкий', 'Эпический', 'Легендарный')),
    price NUMERIC(10,2) NOT NULL CHECK (price >= 0),
    is_tradeable BOOLEAN NOT NULL DEFAULT FALSE,
    is_sellable BOOLEAN NOT NULL DEFAULT FALSE,
    CONSTRAINT fk_items_item_types
        FOREIGN KEY (item_type_id)
        REFERENCES item_types(item_type_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);