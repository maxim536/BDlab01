-- 1. Удаление старых таблиц, если есть
DROP TABLE IF EXISTS Order_contents;
DROP TABLE IF EXISTS Goods;

-- 2. Создание главной таблицы Goods
CREATE TABLE Goods (
    Goods_ID        SERIAL PRIMARY KEY,
    Goods_name      VARCHAR(100) NOT NULL,
    Pack_size       INT NOT NULL,
    Color           VARCHAR(30),
    Characteristics TEXT NOT NULL,
    Country         VARCHAR(50) NOT NULL,
    Manufacturer    VARCHAR(50) NOT NULL,
    Shelf_life      INT
);

ALTER TABLE Goods ADD CONSTRAINT CK_Goods_PackSize  CHECK (Pack_size  > 0);
ALTER TABLE Goods ADD CONSTRAINT CK_Goods_ShelfLife CHECK (Shelf_life > 0);

-- 3. Создание зависимой таблицы Order_contents
CREATE TABLE Order_contents (
    Order_number INT NOT NULL,
    Goods_ID     INT NOT NULL,
    Quantity     INT NOT NULL,
    Packaging    VARCHAR(30),
    CONSTRAINT PK_Order_contents PRIMARY KEY (Order_number, Goods_ID),
    CONSTRAINT FK_Order_contents_Goods FOREIGN KEY (Goods_ID) REFERENCES Goods (Goods_ID)
        ON UPDATE CASCADE ON DELETE CASCADE
);

ALTER TABLE Order_contents ADD CONSTRAINT CK_Order_contents_OrderNumber CHECK (Order_number > 0);
ALTER TABLE Order_contents ADD CONSTRAINT CK_Order_contents_Quantity    CHECK (Quantity > 0);

-- 4. Заполнение товаров (все 15 штук сразу, включая те, что были в CSV)
INSERT INTO Goods (Goods_name, Pack_size, Color, Characteristics, Country, Manufacturer, Shelf_life)
VALUES
 ('Товар 1 (ручной ввод)', 10, 'белый', 'Характеристики 1', 'Россия', 'Производитель 1', 12),
 ('Спагетти Барилла', 20, 'жёлтый', 'Макаронные изделия, 450 г', 'Италия', 'Barilla', 24),
 ('Товар 3 (ручной ввод)', 5, NULL, 'Характеристики 3', 'Россия', 'Производитель 3', 18),
 ('Стиральный порошок «Тайд» 3 кг', 6, 'белый', 'Для автоматических стиральных машин, 3 кг', 'Россия', 'Проктер энд Гэмбл', 24),
 ('Средство для мытья посуды «Fairy» 900 мл', 12, 'зелёный', 'Концентрат с лимоном, 900 мл', 'Германия', 'Проктер энд Гэмбл', 36),
 ('Мыло хозяйственное 72 %, 200 г', 48, 'коричневый', 'Твёрдое, 72 %, 200 г', 'Россия', 'Нэфис Косметикс', 24),
 ('Губки для посуды «Vileda», 5 шт', 20, 'жёлтый', 'Комплект 5 шт с абразивным слоем', 'Германия', 'Фройденберг Хаус', NULL),
 ('Чай чёрный «Ahmad», 100 пакетиков', 10, NULL, 'Чёрный байховый, 100 пак. по 2 г', 'Россия', 'Ahmad Tea', 36),
 ('Сахар-песок, 1 кг', 16, NULL, 'Кристаллический, 1 кг', 'Россия', 'Русагро', 36),
 ('Молоко «Простоквашино» 3,2 %, 930 мл', 12, NULL, 'Пастеризованное, 930 мл', 'Россия', 'Danone Россия', 10),
 ('Крупа гречневая «Увелка», 800 г', 24, NULL, 'Первый сорт, 800 г', 'Россия', 'Увелка', 20),
 ('Масло подсолнечное «Слобода» 1 л', 15, NULL, 'Рафинированное дезодорированное, 1 л', 'Россия', 'Эфко', 12),
 ('Салфетки бумажные «Paseo», 100 шт', 24, 'белый', 'Однослойные, 100 шт', 'Россия', 'Ситибонд', 36),
 ('Пакеты для мусора «Opsun», 30 л, 25 шт', 10, 'синий', 'Рулон, 25 пакетов по 30 л', 'Россия', 'Полимекс', NULL),
 ('Зубная паста «Новый жемчуг», 100 мл', 20, NULL, 'Отбеливающая, 100 мл', 'Россия', 'Невская косметика', 24);

-- 5. Заполнение заказов (все 15 строк сразу)
INSERT INTO Order_contents (Order_number, Goods_ID, Quantity, Packaging)
VALUES
 (1001,  1, 5, 'коробка'),
 (1001,  3, 2, 'пакет'),
 (1001, 11, 3, 'коробка'),
 (1002,  6, 1, 'паллета'),
 (1002,  7, 4, 'коробка'),
 (1002,  9, 2, 'пакет'),
 (1003,  2, 10, 'коробка'),
 (1003,  5, 6, 'коробка'),
 (1004, 12, 8, 'паллета'),
 (1004, 10, 5, 'стрейч-плёнка'),
 (1005,  4, 4, 'коробка'),
 (1005,  8, 1, 'пакет'),
 (1005, 10, 3, 'коробка'),
 (1006, 13, 7, 'паллета'),
 (1006, 15, 2, 'пакет');