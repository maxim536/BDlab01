CREATE TABLE Products (
    Product_ID SERIAL PRIMARY KEY,
    Name VARCHAR(100) NOT NULL,
    Quantity_per_pack INT NOT NULL,
    Color VARCHAR(50) NOT NULL,
    Characteristics TEXT,
    Country VARCHAR(50) NOT NULL,
    Manufacturer VARCHAR(100) NOT NULL,
    Expiration_date DATE NOT NULL
);
CREATE TABLE Order_items (
    Order_item_ID SERIAL PRIMARY KEY,
    Order_number INT NOT NULL,
    Product_ID INT NOT NULL,
    Quantity INT NOT NULL,
    Packaging BOOLEAN NOT NULL,
    CONSTRAINT fk_product
        FOREIGN KEY (Product_ID)
        REFERENCES Products (Product_ID)
        ON UPDATE CASCADE
        ON DELETE CASCADE
);
