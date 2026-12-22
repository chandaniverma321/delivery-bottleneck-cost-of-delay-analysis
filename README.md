# Delivery Pipeline Bottleneck and Cost-of-Delay Analysis

## Problem statement
An e-commerce marketplace promises delivery dates to customers, but some
orders arrive late, which can lead to bad reviews. This project breaks the
order journey into stages (approval, seller handling, carrier transit), finds
which stage, sellers and regions cause most of the delay, estimates the
revenue and customer satisfaction lost because of it, and recommends where
to act first.

## Dataset
[Olist Brazilian E-Commerce Public Dataset (Kaggle)](https://www.kaggle.com/datasets/olistbr/brazilian-ecommerce)

The CSV files are not included in this repo. Download them from Kaggle.

## Tools
MySQL, Python (pandas), Power BI / Tableau

## Data loading and cleaning
- Compared row counts with the source data. The import wizard had loaded
  only 32,340 of 32,951 products and 279 of 99,224 reviews, so I reloaded
  both tables with `LOAD DATA`.
- Changed blank order dates to NULL.
- Converted five date columns from text to DATETIME.
- Added `delivery_delay_days` (actual delivery date minus promised date).
  A positive number means the order was late.

## Findings so far
- 6.8% of delivered orders (6,534 of 96,478) arrived after the promised date.
- 8 delivered orders have no delivery date, so they are not counted in the
  late percentage.

## Project files
- `sql/01_data_loading.sql`: reloads the two incomplete tables
- `sql/02_data_cleaning.sql`: fixes dates and adds the delay column

## Next steps
- Compare review scores for late and on-time orders
- Find which stage, sellers and states cause the most delay
- Estimate the cost of delay
- Build the dashboard

## Status
In progress
