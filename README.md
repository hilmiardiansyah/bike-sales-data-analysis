# Bike Sales Data Analysis

## Project Overview

This project focuses on analyzing bike sales data to understand sales performance, customer purchasing behavior, product performance, and store performance.

The analysis uses SQL, Python, and Power BI to transform sales data into meaningful insights that can support business decision-making.

## Project Objectives

The main objectives of this project are:

- Analyze total orders, revenue, average order value, and units sold.
- Understand customer purchasing behavior and transaction frequency.
- Identify cities and states with the highest number of orders.
- Evaluate store performance.
- Identify popular products, brands, and product categories.
- Build an interactive dashboard to present key business insights.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Database creation, data type conversion, and data joining |
| SQL | Data preparation and querying |
| Python | Data cleaning and exploratory data analysis |
| Pandas & NumPy | Data manipulation |
| Matplotlib & Seaborn | Data visualization |
| Power BI | Interactive dashboard and business reporting |

## Project Workflow

### 1. SQL – Database Preparation

- Created relational database tables.
- Adjusted data types for selected columns.
- Checked missing values in the source tables.
- Joined multiple tables to create an integrated sales dataset.
- Prepared datasets for further analysis.

### 2. Python – Data Cleaning

Using Pandas and NumPy, the analysis included:

- Inspecting dataset structure and data types.
- Checking missing values.
- Identifying duplicate records.
- Converting date columns into datetime format.
- Reviewing missing shipping dates in relation to order status.
- Removing columns not required for the exploratory analysis.

The integrated dataset contains 4,722 rows and 20 columns before the selected columns were removed during cleaning.

A total of 508 missing values were identified in `shipped_date`. These were associated with orders whose shipping requirements had not been fulfilled in the analyzed data. The missing dates were not replaced with artificial values.

### 3. Exploratory Data Analysis (EDA)

The analysis explored:

- Total number of transactions.
- Total revenue and average order value.
- Total units sold.
- Quantity purchased per transaction.
- Customer transaction frequency.
- Sales distribution by city and state.
- Store performance.
- Product, brand, and category performance.

### 4. Power BI – Dashboard

The Power BI dashboard presents the results of the sales analysis through interactive visualizations and key performance indicators.

The dashboard file is available in the `PowerBI` folder.

## Key Findings

Based on the Python exploratory data analysis:

| Metric | Result |
|---|---:|
| Total Transactions | 1,615 |
| Total Revenue | 7,689,116.56 |
| Average Order Value | 4,761.06 |
| Total Units Sold | 7,078 |
| Integrated Dataset Rows | 4,722 |

Revenue was calculated using:

`Quantity × Item Price × (1 - Discount)`

### Customer & Geographic Insights

- The highest transaction frequency per customer name was three orders.
- The most common customer transaction frequency was one order.
- New York recorded the highest number of orders with 1,093 transactions.
- California recorded 348 transactions.
- Texas recorded 174 transactions.

### Store Performance

| Store | Total Orders |
|---|---:|
| Baldwin Bikes | 1,093 |
| Santa Cruz Bikes | 348 |
| Rowlett Bikes | 174 |

### Product & Brand Insights

- Electra recorded the highest total quantity sold, with 2,612 units.
- Trek generated the highest brand revenue, approximately 4,602,754.35.
- Cruisers Bicycles recorded the highest number of orders among product categories, with 959 orders.
- Mountain Bikes generated the highest category revenue, approximately 2,715,079.53.

## Repository Structure

```text
bike-sales-data-analysis/
│
├── README.md
├── Dataset/
│   ├── Raw/
│   └── Processed/
├── SQL/
│   └── bike_sales_analysis.sql
├── Python/
│   └── Bike_Sales_Analysis.ipynb
└── PowerBI/
    └── Bike_Sales_Dashboard.pbix
```

## Files Included

- **SQL:** Database table creation, data type adjustments, and table joins.
- **Python Notebook:** Data cleaning and exploratory data analysis.
- **Processed Dataset:** Integrated datasets used in the analysis.
- **Power BI:** Dashboard file for exploring sales performance.

## Conclusion

This project provided an opportunity to practice data preparation, SQL querying, Python-based data analysis, and business intelligence reporting.

The analysis highlights differences in customer purchasing behavior, geographic sales distribution, store performance, and product performance.

These findings can help identify areas for further investigation and potential business improvement.

---

**Author:** Hilmi Ardiansyah  
**Field:** Data Analytics  
**Tools:** PostgreSQL | SQL | Python | Power BI
