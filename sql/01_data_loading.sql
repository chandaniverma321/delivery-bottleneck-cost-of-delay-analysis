-- 01_data_loading.sql
-- All 8 tables were first loaded with the MySQL Workbench
-- Table Data Import Wizard. A row count check showed that
-- products (32,340 of 32,951) and reviews (279 of 99,224)
-- were incomplete, so I reloaded these two with LOAD DATA.
-- Replace path/to/data with your own folder.

USE olist;
SET GLOBAL local_infile = 1;

-- Products: expected 32,951 rows
TRUNCATE TABLE olist_products_dataset;

LOAD DATA LOCAL INFILE 'path/to/data/olist_products_dataset.csv'
INTO TABLE olist_products_dataset
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(product_id, @cat, @a, @b, @c, @d, @e, @f, @g)
SET product_category_name = NULLIF(@cat, ''),
    product_name_lenght = NULLIF(@a, ''),
    product_description_lenght = NULLIF(@b, ''),
    product_photos_qty = NULLIF(@c, ''),
    product_weight_g = NULLIF(@d, ''),
    product_length_cm = NULLIF(@e, ''),
    product_height_cm = NULLIF(@f, ''),
    product_width_cm = NULLIF(TRIM(TRAILING '\r' FROM @g), '');

-- Reviews: expected 99,224 rows
TRUNCATE TABLE olist_order_reviews_dataset;

LOAD DATA LOCAL INFILE 'path/to/data/olist_order_reviews_dataset.csv'
INTO TABLE olist_order_reviews_dataset
CHARACTER SET utf8mb4
FIELDS TERMINATED BY ',' ENCLOSED BY '"' ESCAPED BY ''
LINES TERMINATED BY '\n'
IGNORE 1 LINES
(review_id, order_id, review_score, @title, @msg, review_creation_date, @ans)
SET review_comment_title = NULLIF(@title, ''),
    review_comment_message = NULLIF(@msg, ''),
    review_answer_timestamp = TRIM(TRAILING '\r' FROM @ans);

-- Check row counts
SELECT COUNT(*) FROM olist_products_dataset;
SELECT COUNT(*) FROM olist_order_reviews_dataset;