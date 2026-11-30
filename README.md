# Marketplace Intelligence Platform
### Seller Acquisition & Business Performance Analysis

## Project Overview

This project analyzes an e-commerce marketplace dataset to evaluate seller acquisition performance, understand lead conversion patterns, examine deal-closing timelines, and investigate declared revenue indicators.

The primary objective is to transform raw marketplace data into meaningful business insights using Python, SQL, PostgreSQL, and Jupyter Notebook.

The analysis focuses on seller acquisition effectiveness, lead source performance, closing efficiency, seller identification consistency, and data quality limitations.

## Business Objectives

The project addresses the following business questions:

- What percentage of marketing-qualified leads resulted in closed deals?
- Which lead sources generated the highest number of closed deals?
- How does conversion performance vary across acquisition cohorts?
- How long does it take to close seller acquisition deals?
- Which business segments account for the largest number of closed deals?
- How consistently can acquired sellers be matched with the marketplace sellers dataset?
- What patterns appear in declared monthly revenue?
- What data quality limitations should be considered before making business decisions?

## Tools & Technologies

| Tool | Purpose |
|---|---|
| Python | Data profiling, cleaning, and quality validation |
| Pandas & NumPy | Data manipulation and analysis |
| PostgreSQL | Relational database storage and querying |
| SQL | Business analysis, aggregations, and validation |
| Jupyter Notebook | Exploratory analysis and documentation |

## Dataset Overview

The project uses the Olist Brazilian e-commerce dataset and its associated marketing-qualified lead and closed-deal datasets.

The complete dataset consists of 11 CSV files:

- Orders
- Customers
- Order Items
- Order Payments
- Order Reviews
- Products
- Sellers
- Geolocation
- Marketing Qualified Leads
- Closed Deals
- Product Category Translation

**Total records: 1,559,764**

The dataset contains multiple relational entities and different levels of granularity, requiring careful validation before combining tables.

## Project Workflow

### 1. Data Profiling

Performed an initial assessment of the 11 datasets to understand:

- Dataset dimensions and structures
- Data types
- Missing values
- Candidate primary keys
- Composite key uniqueness
- Foreign key relationships
- Potential data quality issues

### 2. Data Cleaning

Applied data cleaning procedures using Python and Pandas.

The process included:

- Data type standardization
- Missing-value assessment
- Duplicate and key validation
- Dataset consistency checks
- Financial reconciliation checks

All original records were preserved. Missing values were not automatically imputed.

### 3. Database Development

Created a PostgreSQL database named `marketplace_intelligence`.

The database implementation included:

- Relational schema creation
- Data type validation
- Schema verification
- CSV data loading
- Loaded-data validation

### 4. SQL Business Analysis

Developed SQL queries to investigate seller acquisition performance.

The analysis covers:

- Overall lead conversion
- Lead origin performance
- Monthly acquisition cohorts
- Time-to-close distribution
- Closed deals by business segment
- Seller ID matching
- Acquisition source and segment comparisons
- Declared monthly revenue patterns

## Key Business Findings

### 1. Overall Seller Acquisition Conversion

| Metric | Result |
|---|---:|
| Total Marketing Qualified Leads | 8,000 |
| Closed Deals | 842 |
| Leads without a recorded closed deal | 7,158 |
| Overall Conversion Rate | 10.53% |

The overall conversion rate provides a baseline for evaluating seller acquisition performance.

### 2. Lead Source Performance

- Organic Search generated the highest number of closed deals, with 271.
- Paid Search recorded a conversion rate of 12.30%.
- Organic Search recorded a conversion rate of 11.80%.

Lead volume and conversion rate provide different perspectives on acquisition performance and should be evaluated together.

### 3. Deal Closing Efficiency

Among 841 deals with valid closing-duration values:

| Metric | Result |
|---|---:|
| Average Time to Close | 48.50 days |
| Median Time to Close | 14 days |
| Closed Within 30 Days | 65.87% |

The median is substantially lower than the average, indicating that some deals take considerably longer to close.

One negative-duration record was excluded from duration statistics but retained in the source data.

### 4. Business Segment Distribution

The five largest segments by closed deal count were:

1. Home Decor — 105 deals
2. Health & Beauty — 93 deals
3. Car Accessories — 77 deals
4. Household Utilities — 71 deals
5. Construction Tools & House Garden — 69 deals

Together, these segments represented approximately 49.29% of all closed deals.

### 5. Seller ID Matching

| Metric | Result |
|---|---:|
| Closed Deals with Matching Seller IDs | 380 |
| Unmatched Seller IDs | 462 |
| Seller ID Matching Rate | 45.13% |

The matching rate highlights an important data integration limitation between the closed-deals dataset and the marketplace sellers dataset.

An unmatched seller ID does not necessarily mean that the seller was inactive or unsuccessful.

### 6. Declared Monthly Revenue

The closed-deals dataset contains 842 declared monthly revenue records:

- 797 records contain zero.
- 45 records contain positive values.

These values require further validation before being used as reliable financial performance indicators.

They should not be interpreted as verified actual revenue.

## Data Quality & Analytical Considerations

Several limitations were identified during the project:

- Some datasets contain missing values.
- Certain relationships between datasets are incomplete.
- Seller identifiers do not consistently match across datasets.
- The declared monthly revenue field contains a large proportion of zero values.
- The currency and reporting basis of declared revenue have not been independently verified.
- Some acquisition cohorts may have had less time to generate closed deals.

Special attention was given to preserving the correct level of granularity when joining relational tables to avoid duplicate counting and aggregation errors.

## Business Recommendations

Based on the analytical findings:

1. Improve seller identifier consistency across acquisition and marketplace systems.
2. Monitor acquisition sources using both lead volume and conversion rates.
3. Investigate the reasons behind unmatched seller records.
4. Capture business segment information earlier in the acquisition funnel.
5. Monitor deal-closing duration to identify potential process inefficiencies.
6. Validate declared revenue information before using it in financial performance reporting.

These recommendations are based on observed data patterns and should be validated with additional operational information.

## Project Structure

```text
marketplace-intelligence-platform/
│
├── data/
│   ├── raw/
│   ├── processed/
│   └── quality_reports/
│
├── docs/
│   ├── data_dictionary.md
│   └── marketplace_erd.md
│
├── notebooks/
│   ├── 01_data_profiling.ipynb
│   └── 02_data_cleaning.ipynb
│
├── reports/
│   ├── candidate_primary_keys.csv
│   ├── composite_key_validation.csv
│   ├── foreign_key_validation.csv
│   ├── initial_data_profile.csv
│   ├── missing_values_analysis.csv
│   └── seller_acquisition_analysis.md
│
├── scripts/
│   ├── load_data.py
│   └── test_db_connection.py
│
├── sql/
│   ├── 01_create_schema.sql
│   ├── 02_verify_schema.sql
│   ├── 03_fix_product_data_types.sql
│   ├── 04_verify_data_types.sql
│   ├── 05_fix_closed_deals_column.sql
│   ├── 06_validate_loaded_data.sql
│   └── analytics/
│       └── 01_seller_acquisition.sql
│
├── .gitignore
├── README.md
└── requirements.txt
```

## How to Reproduce the Analysis

### Prerequisites

- Python 3.11
- PostgreSQL
- Git
- Jupyter Notebook

### Setup

1. Clone the repository.
2. Create and activate a Python virtual environment.
3. Install dependencies from `requirements.txt`.
4. Obtain the original Olist datasets and place the CSV files in `data/raw/`.
5. Configure the local database connection using environment variables.
6. Run the profiling and cleaning notebooks.
7. Execute the SQL schema creation and validation scripts in order.
8. Load the processed datasets into PostgreSQL using the provided loading script.
9. Execute the analytical SQL queries.
10. Review the results in the reports directory.

Database credentials and environment files should remain local and must not be committed to the repository.

## Conclusion

This project demonstrates an end-to-end analytical workflow, from raw data profiling and cleaning to relational database development and SQL-based business analysis.

It highlights practical skills in data preparation, relational data modeling, SQL analytics, data quality assessment, and translating analytical findings into business recommendations.

**Primary Focus:** Data Analytics | SQL | PostgreSQL | Python