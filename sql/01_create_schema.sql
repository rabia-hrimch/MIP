
-- =====================================================
-- Marketplace Intelligence Platform
-- Database Schema
-- PostgreSQL 18
-- =====================================================

-- 1. CUSTOMERS
CREATE TABLE IF NOT EXISTS customers (
    customer_id VARCHAR(50) PRIMARY KEY,
    customer_unique_id VARCHAR(50),
    customer_zip_code_prefix VARCHAR(5),
    customer_city VARCHAR(100),
    customer_state VARCHAR(2)
);

-- 2. SELLERS
CREATE TABLE IF NOT EXISTS sellers (
    seller_id VARCHAR(50) PRIMARY KEY,
    seller_zip_code_prefix VARCHAR(5),
    seller_city VARCHAR(100),
    seller_state VARCHAR(2)
);

-- 3. CATEGORY TRANSLATION
CREATE TABLE IF NOT EXISTS category_translation (
    product_category_name VARCHAR(150) PRIMARY KEY,
    product_category_name_english VARCHAR(150)
);

-- 4. PRODUCTS
CREATE TABLE IF NOT EXISTS products (
    product_id VARCHAR(50) PRIMARY KEY,
    product_category_name VARCHAR(150),
    product_name_lenght INTEGER,
    product_description_lenght INTEGER,
    product_photos_qty INTEGER,
    product_weight_g NUMERIC,
    product_length_cm NUMERIC,
    product_height_cm NUMERIC,
    product_width_cm NUMERIC,
    flag_missing_catalog_data BOOLEAN,
    flag_all_catalog_data_missing BOOLEAN,
    flag_missing_physical_data BOOLEAN,
    flag_zero_weight BOOLEAN,
    flag_untranslated_category BOOLEAN
);

-- 5. ORDERS
CREATE TABLE IF NOT EXISTS orders (
    order_id VARCHAR(50) PRIMARY KEY,
    customer_id VARCHAR(50) NOT NULL REFERENCES customers(customer_id),
    order_status VARCHAR(30),
    order_purchase_timestamp TIMESTAMP,
    order_approved_at TIMESTAMP,
    order_delivered_carrier_date TIMESTAMP,
    order_delivered_customer_date TIMESTAMP,
    order_estimated_delivery_date TIMESTAMP,
    flag_carrier_before_purchase BOOLEAN,
    flag_delivery_before_carrier BOOLEAN,
    flag_delivered_missing_delivery_date BOOLEAN,
    flag_late_delivery BOOLEAN,
    flag_any_date_sequence_issue BOOLEAN
);

-- 6. ORDER ITEMS
CREATE TABLE IF NOT EXISTS order_items (
    order_id VARCHAR(50) NOT NULL REFERENCES orders(order_id),
    order_item_id INTEGER NOT NULL,
    product_id VARCHAR(50) NOT NULL REFERENCES products(product_id),
    seller_id VARCHAR(50) NOT NULL REFERENCES sellers(seller_id),
    shipping_limit_date TIMESTAMP,
    price NUMERIC(12,2),
    freight_value NUMERIC(12,2),
    order_purchase_timestamp TIMESTAMP,
    shipping_days_after_purchase NUMERIC,
    flag_shipping_limit_over_90_days BOOLEAN,
    flag_shipping_limit_over_365_days BOOLEAN,
    flag_zero_freight_value BOOLEAN,
    PRIMARY KEY (order_id, order_item_id)
);

-- 7. ORDER PAYMENTS
CREATE TABLE IF NOT EXISTS order_payments (
    order_id VARCHAR(50) NOT NULL REFERENCES orders(order_id),
    payment_sequential INTEGER NOT NULL,
    payment_type VARCHAR(50),
    payment_installments INTEGER,
    payment_value NUMERIC(12,2),
    flag_zero_payment_value BOOLEAN,
    flag_zero_installments BOOLEAN,
    flag_payment_type_not_defined BOOLEAN,
    PRIMARY KEY (order_id, payment_sequential)
);

-- 8. ORDER REVIEWS
CREATE TABLE IF NOT EXISTS order_reviews (
    review_id VARCHAR(50) NOT NULL,
    order_id VARCHAR(50) NOT NULL REFERENCES orders(order_id),
    review_score INTEGER,
    review_comment_title TEXT,
    review_comment_message TEXT,
    review_creation_date TIMESTAMP,
    review_answer_timestamp TIMESTAMP,
    flag_missing_comment_title BOOLEAN,
    flag_missing_comment_message BOOLEAN,
    flag_answer_before_creation BOOLEAN,
    PRIMARY KEY (review_id, order_id)
);

-- 9. GEOLOCATION
CREATE TABLE IF NOT EXISTS geolocation (
    geolocation_zip_code_prefix VARCHAR(5),
    geolocation_lat NUMERIC,
    geolocation_lng NUMERIC,
    geolocation_city VARCHAR(150),
    geolocation_state VARCHAR(2),
    flag_exact_duplicate_row BOOLEAN,
    flag_duplicate_zip_coordinate BOOLEAN,
    flag_zip_multiple_states BOOLEAN,
    flag_outside_brazil_bbox BOOLEAN
);

-- 10. MARKETING QUALIFIED LEADS
CREATE TABLE IF NOT EXISTS marketing_qualified_leads (
    mql_id VARCHAR(50) PRIMARY KEY,
    first_contact_date DATE,
    landing_page_id VARCHAR(100),
    origin VARCHAR(100),
    flag_missing_origin BOOLEAN,
    flag_missing_landing_page BOOLEAN
);

-- 11. CLOSED DEALS
CREATE TABLE IF NOT EXISTS closed_deals (
    mql_id VARCHAR(50) PRIMARY KEY
        REFERENCES marketing_qualified_leads(mql_id),
    seller_id VARCHAR(50),
    sdr_id VARCHAR(50),
    sr_id VARCHAR(50),
    won_date TIMESTAMP,
    business_segment VARCHAR(150),
    lead_type VARCHAR(100),
    lead_behaviour_profile VARCHAR(100),
    has_company BOOLEAN,
    has_gtin BOOLEAN,
    average_stock VARCHAR(100),
    business_type VARCHAR(100),
    declared_product_catalog_size NUMERIC,
    declared_monthly_revenue NUMERIC,
    flag_missing_business_segment BOOLEAN,
    flag_missing_lead_type BOOLEAN,
    flag_missing_lead_behaviour_profile BOOLEAN,
    flag_missing_business_type BOOLEAN,
    flag_missing_has_company BOOLEAN,
    flag_missing_has_gtin BOOLEAN,
    flag_missing_average_stock BOOLEAN,
    flag_missing_catalog_size BOOLEAN,
    flag_unmatched_seller_id BOOLEAN,
    flag_zero_declared_monthly_revenue BOOLEAN
);

-- =====================================================
-- INDEXES
-- =====================================================

CREATE INDEX IF NOT EXISTS idx_orders_customer_id
    ON orders(customer_id);

CREATE INDEX IF NOT EXISTS idx_orders_purchase_timestamp
    ON orders(order_purchase_timestamp);

CREATE INDEX IF NOT EXISTS idx_orders_status
    ON orders(order_status);

CREATE INDEX IF NOT EXISTS idx_order_items_product_id
    ON order_items(product_id);

CREATE INDEX IF NOT EXISTS idx_order_items_seller_id
    ON order_items(seller_id);

CREATE INDEX IF NOT EXISTS idx_order_payments_order_id
    ON order_payments(order_id);

CREATE INDEX IF NOT EXISTS idx_order_reviews_order_id
    ON order_reviews(order_id);

CREATE INDEX IF NOT EXISTS idx_customers_unique_id
    ON customers(customer_unique_id);

CREATE INDEX IF NOT EXISTS idx_closed_deals_seller_id
    ON closed_deals(seller_id);
