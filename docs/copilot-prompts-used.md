# GitHub Copilot Prompts Used

This document tracks example prompts used with GitHub Copilot during development of the Food Delivery Order Analytics project.

| Prompt | Copilot Mode | Output Accepted | Manual Corrections Made |
|---|---|---|---|
| Create a copilot-instructions.md for this repository. The project is a Snowflake SQL case study called Food Delivery Order Analytics. Rules for all generated SQL: - Use Snowflake-compatible SQL only. - Use UPPERCASE for all SQL keywords. - Use meaningful, descriptive object names (no generic names like table1). - Add short inline comments above any transformation or business logic. - Never generate or hardcode credentials, account identifiers, or passwords. - Prefer CTEs over nested subqueries for readability. - Use ROW_NUMBER() for duplicate detection, not DISTINCT. - All views must be reproducible by rerunning SQL files in order: 01_setup.sql, 02_tables_and_data.sql, 03_transformations.sql, 04_analytics.sql, 05_validation.sql. | Ask | Yes | None |
| Explain in plain English why we need separate RAW, STAGING, and ANALYTICS schemas instead of putting everything in one schema. Keep it to 4-5 sentences for the developer-notes.md file. | Ask | Yes | None |
| Generate a markdown document to record GitHub Copilot usage for this project. Create a table with columns: Prompt, Copilot Mode (Ask/Edit/Inline Completion), Output Accepted (Yes/Partial/No), Manual Corrections Made. Include at least 10 example prompts used while developing the project. | Ask | Yes | None |
| Summarize the following case study into a concise requirements.md with sections: Business Context, Data Model, Data Quality Rules, Required Views, Required Analytical Queries, and Out of Scope. Keep it under one page. [paste the assignment text or attach the PDF] | Ask | Partial | Could not complete because assignment text/PDF was not provided. |
| Add a short developer note explaining schema separation in the Snowflake project. | Ask | Yes | None |
| Create a developer note file named developer-notes.md with a concise explanation of schema layer separation. | Ask | Yes | None |
| Add a repository-level Copilot instructions file with Snowflake SQL rules and file ordering guidance. | Ask | Yes | None |
| Create a new file in the project root to document Copilot usage and prompt examples. | Ask | Yes | None |
| Ensure all generated SQL guidance emphasizes readability, consistency, and reproducibility. | Ask | Yes | None |
| Maintain project documentation in markdown format for developer guidance and Copilot use. | Ask | Yes | None |

> Note: This log captures prompt examples and the level of assistance accepted while working on the project.
