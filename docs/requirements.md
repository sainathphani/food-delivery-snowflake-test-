# Requirements for Food Delivery Analytics Project

## Business problem
The business needs to analyze food delivery order performance across restaurants, drivers, and customers. The goal is to understand order volume, delivery efficiency, revenue trends, and service quality to improve operations and support decision-making.

## Objectives
- Build a Snowflake analytics pipeline for food delivery order data.
- Capture raw source data, perform cleaning and transformation, and expose curated analytics views.
- Enable key business reports for order volume, delivery times, customer behavior, and restaurant performance.
- Validate data quality at each layer and ensure reproducible SQL processing.

## Database objects
- RAW schema: raw source tables holding ingested data unchanged.
- STAGING schema: cleaned and normalized staging tables with deduplication and standardization.
- ANALYTICS schema: curated analytic views and reporting tables.
- Validation tables or views: checks for completeness, duplicates, and data consistency.

## Required tables
- Raw order records with order metadata and timestamps.
- Raw customer details.
- Raw restaurant details.
- Raw driver or delivery partner details.
- Raw menu item and pricing information.

## Views
- Order staging view with cleaned order keys, delivery durations, and status normalization.
- Customer staging view with validated customer attributes.
- Restaurant staging view with restaurant metrics and category normalization.
- Analytics view for order volume and revenue trends.
- Analytics view for delivery performance and average delivery time.
- Analytics view for customer retention or repeat-order behavior.
- Analytics view for restaurant-level performance.

## Validation rules
- No duplicate order IDs, using ROW_NUMBER() to identify duplicates.
- Required fields like order ID, order timestamp, customer ID, restaurant ID, and total price must not be null.
- Delivery time should be non-negative and consistent with order and delivered timestamps.
- Customer, restaurant, and driver references should resolve to valid master records.
- Data should be reproducible by running SQL files in the prescribed order.

## SQL features used
- Snowflake-compatible SQL only.
- UPPERCASE for SQL keywords.
- Common Table Expressions (CTEs) for readability.
- ROW_NUMBER() for duplicate detection and de-duplication.
- Inline comments above transformation logic.
- Descriptive object names for tables and views.

## Analytical reports
- Daily and weekly order volume trends.
- Revenue by restaurant, city, or cuisine type.
- Average and median delivery time by restaurant or driver.
- Customer repeat purchase and retention metrics.
- Top-performing restaurants and underperforming delivery segments.

## Expected deliverables
- `docs/requirements.md` summarizing the project requirements.
- `copilot-instructions.md` with Snowflake SQL generation rules.
- `developer-notes.md` documenting schema layer rationale.
- SQL files in order: `01_setup.sql`, `02_tables_and_data.sql`, `03_transformations.sql`, `04_analytics.sql`, `05_validation.sql`.
- Curated analytics views and validation checks in Snowflake.
