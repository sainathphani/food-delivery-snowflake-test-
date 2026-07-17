# Food Delivery Analytics — Snowflake Submission

## Project overview
This project builds a Snowflake analytics pipeline for a food delivery business. It includes raw data ingestion, staging transformations, validation checks, and analytical output for restaurant and customer performance.

## Business problem
The business needs a reliable way to analyze order revenue, delivery performance, restaurant outcomes, and customer behavior. The goal is to surface operational insights while enforcing data quality and reproducible SQL processing.

## Folder structure
- `sql/01_setup.sql` — create database and schemas
- `sql/02_tables_and_data.sql` — define raw tables and insert sample data
- `sql/03_transformations.sql` — staging views, invalid order detection, clean orders, analytics view
- `sql/04_analytics.sql` — report queries for business metrics
- `sql/05_validation.sql` — validation queries to verify pipeline integrity
- `docs/` — project documentation, requirements, Copilot usage logs
- `copilot-instructions.md` — SQL generation rules for the repository

## Execution order
1. `sql/01_setup.sql`
2. `sql/02_tables_and_data.sql`
3. `sql/03_transformations.sql`
4. `sql/04_analytics.sql`
5. `sql/05_validation.sql`

## Validation rules
- Detect negative order amounts
- Identify unsupported order status values
- Flag orders with invalid restaurant IDs
- Verify delivered orders include delivery minutes
- Remove duplicate orders using `ROW_NUMBER()` and keep the latest record

## Transformation logic
- Raw source tables are loaded into `RAW` schema
- `STAGING.INVALID_ORDERS` flags malformed or inconsistent orders
- `STAGING.CLEAN_ORDERS` filters invalid rows and deduplicates by latest `ORDER_DATE`
- `NET_ORDER_VALUE` is calculated as `ORDER_AMOUNT + DELIVERY_FEE - DISCOUNT_AMOUNT`

## Analytics produced
- Restaurant revenue and ranking
- Order status distribution
- Average delivery time by restaurant
- Cancelled order counts
- Top customers by spending
- Daily delivered revenue
- Repeat customer metrics
- Delayed deliveries above 40 minutes
- Monthly revenue trend

## Expected output
- Cleaned order dataset in `STAGING.CLEAN_ORDERS`
- Invalid order report in `STAGING.INVALID_ORDERS`
- Restaurant performance view in `ANALYTICS.RESTAURANT_PERFORMANCE`
- Business report queries in `sql/04_analytics.sql`
- Validation results in `sql/05_validation.sql`

## GitHub Copilot usage
GitHub Copilot was used to generate documentation and SQL scaffolding. Prompt history and usage notes are recorded in `docs/copilot-prompts-used.md`.

## Submission checklist
- [x] Database and schema creation script
- [x] Raw table definitions and sample data load
- [x] Staging invalid-order detection
- [x] Clean orders creation with deduplication
- [x] Analytical query generation
- [x] Validation query coverage
- [x] Documentation added for requirements and Copilot usage
