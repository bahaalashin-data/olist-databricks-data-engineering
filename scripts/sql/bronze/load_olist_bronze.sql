--run on sql editor on databricks workspace to create the bronze tables for olist dataset

CREATE SCHEMA IF NOT EXISTS workspace.olist_bronze;

-- 1. Orders
CREATE OR REPLACE TABLE workspace.olist_bronze.orders AS
SELECT * FROM read_files(
  '/Volumes/workspace/olist_raw/landing_files/olist_orders_dataset.csv',
  format => 'csv', header => true, inferSchema => true
);

-- 2. Customers
CREATE OR REPLACE TABLE workspace.olist_bronze.customers AS
SELECT * FROM read_files(
  '/Volumes/workspace/olist_raw/landing_files/olist_customers_dataset.csv',
  format => 'csv', header => true, inferSchema => true
);

-- 3. Order Items
CREATE OR REPLACE TABLE workspace.olist_bronze.order_items AS
SELECT * FROM read_files(
  '/Volumes/workspace/olist_raw/landing_files/olist_order_items_dataset.csv',
  format => 'csv', header => true, inferSchema => true
);

-- 4. Order Payments
CREATE OR REPLACE TABLE workspace.olist_bronze.order_payments AS
SELECT * FROM read_files(
  '/Volumes/workspace/olist_raw/landing_files/olist_order_payments_dataset.csv',
  format => 'csv', header => true, inferSchema => true
);

-- 5. Order Reviews
CREATE OR REPLACE TABLE workspace.olist_bronze.order_reviews AS
SELECT * FROM read_files(
  '/Volumes/workspace/olist_raw/landing_files/olist_order_reviews_dataset.csv',
  format => 'csv', header => true, inferSchema => true
);

-- 6. Products
CREATE OR REPLACE TABLE workspace.olist_bronze.products AS
SELECT * FROM read_files(
  '/Volumes/workspace/olist_raw/landing_files/olist_products_dataset.csv',
  format => 'csv', header => true, inferSchema => true
);

-- 7. Sellers
CREATE OR REPLACE TABLE workspace.olist_bronze.sellers AS
SELECT * FROM read_files(
  '/Volumes/workspace/olist_raw/landing_files/olist_sellers_dataset.csv',
  format => 'csv', header => true, inferSchema => true
);

-- 8. Geolocation
CREATE OR REPLACE TABLE workspace.olist_bronze.geolocation AS
SELECT * FROM read_files(
  '/Volumes/workspace/olist_raw/landing_files/olist_geolocation_dataset.csv',
  format => 'csv', header => true, inferSchema => true
);

-- 9. Product Category Name Translation
CREATE OR REPLACE TABLE workspace.olist_bronze.product_category_name_translation AS
SELECT * FROM read_files(
  '/Volumes/workspace/olist_raw/landing_files/product_category_name_translation.csv',
  format => 'csv', header => true, inferSchema => true
);