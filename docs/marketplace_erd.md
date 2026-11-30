# Marketplace Intelligence Platform - Entity Relationship Diagram (ERD)

## 1. Overview

This document describes the logical data model for the Olist Marketplace Intelligence Platform.

The ERD covers two main business areas:

- **Core Marketplace:** Customers, Orders, Order Items, Payments, Reviews, Products, Sellers, Geolocation, and Category Translation.
- **Marketing and Seller Acquisition:** Marketing Qualified Leads and Closed Deals.

The model is based on the observed dataset structures and the data quality validation performed during the profiling phase.

## 2. Entity Relationship Diagram

```mermaid
erDiagram

    
    CUSTOMERS ||--|| ORDERS : associated_with
    ORDERS ||--o{ ORDER_ITEMS : contains
    ORDERS ||--o{ PAYMENTS : has
    ORDERS ||--o{ REVIEWS : receives

    PRODUCTS ||--o{ ORDER_ITEMS : appears_in
    SELLERS ||--o{ ORDER_ITEMS : fulfills

    
    CATEGORY_TRANSLATION o|--o{ PRODUCTS : translates

    MARKETING_QUALIFIED_LEADS ||--o| CLOSED_DEALS : converts_to

    CUSTOMERS {
        string customer_id PK
        string customer_unique_id
        string customer_zip_code_prefix
        string customer_city
        string customer_state
    }

    ORDERS {
        string order_id PK
        string customer_id FK
        string order_status
        datetime order_purchase_timestamp
        datetime order_approved_at
        datetime order_delivered_customer_date
    }

    ORDER_ITEMS {
        string order_id PK, FK
        int order_item_id PK
        string product_id FK
        string seller_id FK
        decimal price
        decimal freight_value
    }

    PAYMENTS {
        string order_id PK, FK
        int payment_sequential PK
        string payment_type
        decimal payment_value
    }

    REVIEWS {
        string review_id PK
        string order_id PK, FK
        int review_score
        datetime review_creation_date
        datetime review_answer_timestamp
    }

    PRODUCTS {
        string product_id PK
        string product_category_name FK
        float product_weight_g
    }

    SELLERS {
        string seller_id PK
        string seller_zip_code_prefix
        string seller_city
        string seller_state
    }

    CATEGORY_TRANSLATION {
        string product_category_name PK
        string product_category_name_english
    }

    MARKETING_QUALIFIED_LEADS {
        string mql_id PK
        string origin
    }

    CLOSED_DEALS {
        string mql_id PK, FK
        string seller_id
        datetime won_date
        string business_segment
        string business_type
    }
    
    GEOLOCATION {
    string geolocation_zip_code_prefix
    float geolocation_lat
    float geolocation_lng
    string geolocation_city
    string geolocation_state
    }
```

## 3. Entity Descriptions and Grain

| Entity | Grain | Primary Key |
|---|---|---|
| CUSTOMERS | One row per customer record | customer_id |
| ORDERS | One row per order | order_id |
| ORDER_ITEMS | One row per item within an order | order_id + order_item_id |
| PAYMENTS | One row per payment sequence within an order | order_id + payment_sequential |
| REVIEWS | One row per review-order combination | review_id + order_id (candidate key) |
| PRODUCTS | One row per product | product_id |
| SELLERS | One row per seller | seller_id |
| CATEGORY_TRANSLATION | One row per Portuguese product category | product_category_name |
| MARKETING_QUALIFIED_LEADS | One row per qualified lead | mql_id |
| CLOSED_DEALS | One row per closed deal | mql_id |
| GEOLOCATION | Geographic records associated with postal-code prefixes and coordinates | No confirmed primary key |

## 4. Relationship Definitions

| Parent Entity | Child Entity | Relationship | Join Key |
|---|---|---|---|
| CUSTOMERS | ORDERS | One-to-Many | customer_id |
| ORDERS | ORDER_ITEMS | One-to-Many | order_id |
| ORDERS | PAYMENTS | One-to-Many | order_id |
| ORDERS | REVIEWS | One-to-Many | order_id |
| PRODUCTS | ORDER_ITEMS | One-to-Many | product_id |
| SELLERS | ORDER_ITEMS | One-to-Many | seller_id |
| CATEGORY_TRANSLATION | PRODUCTS | One-to-Many, partial coverage | product_category_name |
| MARKETING_QUALIFIED_LEADS | CLOSED_DEALS | One-to-Zero-or-One | mql_id |

## 5. Data Model Validation Findings

The following findings were identified during data profiling and relationship validation.

### 5.1 Confirmed Relationships

The following foreign-key relationships passed the validation checks:

- ORDERS.customer_id → CUSTOMERS.customer_id
- ORDER_ITEMS.order_id → ORDERS.order_id
- ORDER_ITEMS.product_id → PRODUCTS.product_id
- ORDER_ITEMS.seller_id → SELLERS.seller_id
- PAYMENTS.order_id → ORDERS.order_id
- REVIEWS.order_id → ORDERS.order_id
- CLOSED_DEALS.mql_id → MARKETING_QUALIFIED_LEADS.mql_id

### 5.2 Partial Category Relationship

The relationship between PRODUCTS and CATEGORY_TRANSLATION is incomplete:

- 610 product records have missing category names.
- 13 product records have non-null category names that are not present in the translation table.
- Two unmatched category names were identified:
  - `portateis_cozinha_e_preparadores_de_alimentos`
  - `pc_gamer`

These records must be preserved. No category translations should be guessed or fabricated.

### 5.3 Reviews Key Consideration

The `review_id` field is not unique across the dataset.

The composite key `(review_id, order_id)` passed the uniqueness validation and is therefore treated as a candidate key.

No exact duplicate review rows were identified.

### 5.4 Closed Deals and Sellers

The `seller_id` values in CLOSED_DEALS do not all match the operational SELLERS table:

- 380 records matched existing sellers.
- 462 records did not match.
- No unmatched deal seller IDs were found in ORDER_ITEMS.

Therefore, a direct foreign-key relationship between CLOSED_DEALS and SELLERS is not enforced in this model.

The unmatched records should be retained for further investigation.

### 5.5 Geolocation

The GEOLOCATION dataset contains multiple records for postal-code prefixes and does not have a confirmed unique primary key.

A postal-code prefix may be associated with multiple cities, states, or coordinates.

For this reason, GEOLOCATION is not connected through a simple one-to-one relationship in the current ERD.

## 6. Analytical Modeling Considerations

The following rules must be considered when building analytical datasets and reporting models:

1. Use `customer_id` to connect CUSTOMERS to ORDERS.
2. Use `customer_unique_id` to identify unique buyers and analyze repeat purchasing behavior.
3. Preserve the original grain of ORDER_ITEMS and PAYMENTS.
4. Do not directly join ORDER_ITEMS and PAYMENTS at order level without pre-aggregation. Multiple item rows and multiple payment rows can multiply records and inflate financial measures.
5. Aggregate item-level and payment-level measures separately before combining them at order grain.
6. Do not remove records solely because of missing foreign keys or unmatched category values.
7. Keep the raw datasets unchanged and document all transformations applied to processed datasets.
8. Treat candidate keys as validated observations, not database constraints, until formally implemented and tested.

## 7. Modeling Scope and Limitations

This ERD represents the logical relationships identified during the initial data profiling phase.

It does not imply that every relationship has complete referential integrity or that every entity has a confirmed physical database constraint.

Additional modeling decisions may be required when building the analytical layer and Power BI semantic model.