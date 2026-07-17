# Copilot Instructions

This repository contains a Snowflake SQL case study called **Food Delivery Order Analytics**.

## SQL Generation Rules

- Use only **Snowflake-compatible SQL**.
- Use **UPPERCASE** for all SQL keywords.
- Use **meaningful, descriptive object names** (avoid generic names like `table1`).
- Add **short inline comments above any transformation or business logic**.
- **Never generate or hardcode credentials, account identifiers, or passwords**.
- Prefer **CTEs over nested subqueries** for readability.
- Use **ROW_NUMBER() for duplicate detection**, not `DISTINCT`.
- Ensure all views are **reproducible by rerunning SQL files in order**:
  1. `01_setup.sql`
  2. `02_tables_and_data.sql`
  3. `03_transformations.sql`
  4. `04_analytics.sql`
  5. `05_validation.sql`

## Notes

- Keep SQL modular and easy to follow.
- Maintain consistent naming conventions across files.
- Aim for clarity and reproducibility in all generated SQL.
