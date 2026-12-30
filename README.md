# \# E-commerce Sales \& Customer Analysis with SQL and Power BI

## Project Overview

This project analyzes an e-commerce dataset using
PostgreSQL and Power BI to evaluate sales performance, profitability,
customer behavior, and revenue trends.

The main objective is to transform raw transactional
data into meaningful business insights that support
data-driven decision-making.

## Tools Used

* PostgreSQL
* pgAdmin 4
* SQL
* Power BI
* Power Query
* DAX

## Project Objectives

* Analyze revenue and profitability.
* Identify top-performing products and categories.
* Understand customer purchasing behavior.
* Evaluate monthly and yearly revenue trends.
* Perform data quality checks.
* Provide actionable business recommendations.

## Dataset Description

The dataset contains e-commerce transactions
from January 2024 to December 2025.

It consists of four relational tables:

|Table|Records|Description|
|-|-:|-|
|customers|2,000|Customer information|
|products|100|Product details and costs|
|orders|10,000|Customer orders and dates|
|order\_items|25,062|Transaction details|

The tables are connected through primary and
foreign keys, enabling relational data analysis.

## SQL Skills Demonstrated

* Data filtering (WHERE, HAVING)
* Aggregate functions (SUM, COUNT, AVG)
* Data grouping (GROUP BY)
* Sorting and ranking (ORDER BY, LIMIT)
* Relational joins (JOIN)
* Subqueries
* Conditional logic (CASE WHEN)
* Window functions (LAG, SUM OVER)
* Date functions (DATE\_TRUNC, EXTRACT)
* Data type casting
* Data quality checks
* Text standardization (TRIM, INITCAP)
* KPI calculation and business analysis



* ## Power BI Skills Demonstrated
* Data cleaning and transformation using Power Query
* Relational data modeling
* DAX measures and KPI calculations
* Customer segmentation
* Interactive dashboards and synchronized slicers
* Filter context and relationship management
* Data visualization and business storytelling
* KPI validation against SQL results
* Test targeted activation campaigns for the 46
  registered customers who made no purchases during
  the analyzed period.



\## Power BI Dashboard



The interactive dashboard consists of three pages,

providing insights into sales performance, product

performance and customer behavior.



\### 1. Sales Overview



![Sales Overview](sales_overview.png)



\### 2. Product Performance



![Product Performance](product_performance.png)



\### 3. Customer Analysis



![Customer Analysis](customer_analysis.png)



## Key Business Findings

* Total revenue reached 7.38 million.
* Total gross profit reached 1.99 million,
with a gross profit margin of 26.9%.
* The average order value was 737.80.
* Revenue increased by 22.67% in 2025.
* Electronics was the leading revenue-generating
category.
* November and December showed the strongest
sales performance in both years.
* Athens and Thessaloniki generated approximately
51.5% of total revenue.
* The top 10 customers contributed only 2.26%
of total revenue, indicating low revenue
concentration among individual customers.
* Medium-value customers represented the
largest customer segment.
* Out of 2,000 registered customers, 1,954 (97.7%)
made at least one purchase, while 46 customers
remained inactive during the analyzed period.

* High-value customers represent approximately 25.5%

&#x20;   of purchasing customers but generate 54.8% of total revenue.

* Medium-value customers represent 40.4% of purchasing

&#x20;   customers and generate approximately 35% of total revenue.

* Low-value customers represent 34.1% of purchasing

&#x20;   customers but generate approximately 10% of total revenue.

## Business Recommendations

* Increase marketing efforts and prepare inventory
ahead of the November and December sales peaks.
* Prioritize high-performing products while
reducing dependence on the Electronics category.
* Develop targeted promotions to encourage
medium-value customers to increase their spending.
* Investigate revenue per customer across cities
to identify potential growth opportunities.
* Monitor monthly revenue growth and profit margins
to evaluate overall business performance.
* Prioritize high-value customer retention, as this

&#x20;   segment generates more than half of total revenue.

## Data Quality \& Validation

The following data quality checks were performed:

* Missing customer names and cities.
* Duplicate customer IDs.
* Zero or negative quantities and unit prices.
* Inconsistent city capitalization and extra spaces.

All four checks passed. No inconsistencies were
identified within the scope of these checks.

## Conclusion

This project demonstrates the ability to combine SQL

and Power BI to analyze relational data, calculate

business KPIs, build interactive dashboards, identify

trends, and provide data-driven business recommendations.

