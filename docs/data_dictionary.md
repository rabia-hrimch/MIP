# Marketplace Intelligence Platform
## Data Dictionary & Data Model — Initial Version

### 1. Core Marketplace Tables

| Table | Grain | Primary Key / Candidate Key |
|---|---|---|
| olist_orders_dataset | One row per order | order_id |
| olist_customers_dataset | One row per customer record | customer_id |
| olist_order_items_dataset | One row per order item | order_id + order_item_id |
| olist_order_payments_dataset | One row per payment sequence | order_id + payment_sequential |
| olist_order_reviews_dataset | One row per review-order record | review_id + order_id |
| olist_products_dataset | One row per product | product_id |
| olist_sellers_dataset | One row per seller | seller_id |
| olist_geolocation_dataset | One geographic record with postal prefix and coordinates | Not established |
| product_category_name_translation | One row per Portuguese product category | product_category_name |

### 2. Marketing Tables

| Table | Grain | Primary Key / Candidate Key |
|---|---|---|
| olist_marketing_qualified_leads_dataset | One row per qualified lead | mql_id |
| olist_closed_deals_dataset | One row per closed deal | mql_id |

### 3. Important Data Quality Findings

- Orders: 99,441 unique order IDs.
- Customers: 99,441 unique customer IDs and 96,096 unique customer_unique IDs.
- Repeat buyers: 2,997 unique customers have multiple orders.
- Order Items: Composite key (order_id, order_item_id) is unique.
- Payments: Composite key (order_id, payment_sequential) is unique.
- Reviews: review_id alone is not unique. Composite key (review_id, order_id) has no duplicates.
- Reviews: No exact duplicate rows detected.
- Products: 610 null category values and 13 products with categories absent from the translation table.
- Geolocation: Postal prefixes are not unique; multiple cities and states may be associated with a prefix.
- Closed Deals: mql_id is unique and non-null.
- Closed Deals to Sellers: 380 of 842 seller IDs match the Sellers table; 462 do not match.
- The 462 unmatched Closed Deals seller IDs were not found in Order Items either.

### 4. Modeling Rules

1. Preserve all raw source files unchanged.
2. Do not remove records solely because of missing or unmatched foreign keys.
3. Use customer_unique_id for buyer-level repeat purchase analysis.
4. Pre-aggregate order items and payments before combining them at order grain.
5. Do not assume every Closed Deals seller ID represents an operational seller.
6. Treat geolocation postal prefixes as non-unique.
7. Document all transformations and quality decisions.