-- Create the analytics database for the food delivery project
CREATE OR REPLACE DATABASE FOOD_DELIVERY_DB;

-- Use the database for subsequent schema creation
USE DATABASE FOOD_DELIVERY_DB;

-- Create the raw data schema for source data ingestion
CREATE OR REPLACE SCHEMA RAW;

-- Create the staging schema for cleaned and normalized data
CREATE OR REPLACE SCHEMA STAGING;

-- Create the analytics schema for curated reporting views and tables
CREATE OR REPLACE SCHEMA ANALYTICS;
