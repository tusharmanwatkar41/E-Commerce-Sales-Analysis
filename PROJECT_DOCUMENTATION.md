# Full Project Documentation

# E-Commerce Sales Analysis
### End-to-End Data Analytics Project

## 1. Project Overview

The E-Commerce Sales Analysis project is an end-to-end data analytics project designed to evaluate business performance using e-commerce sales data.

The project focuses on analyzing sales trends, customer purchasing behavior, product performance, estimated profitability, order status, and product returns.

Using Microsoft Excel, MySQL, Python, and Power BI, raw data is explored, analyzed, and transformed into meaningful business insights through an interactive dashboard.

**Project Details**

| Detail | Information |
|---|---|
| Project Name | E-Commerce Sales Analysis |
| Project Type | End-to-End Data Analytics |
| Domain | E-Commerce |
| Dataset Period | January 2023 – December 2025 |
| Currency | Indian Rupees (INR) |
| Tools | Excel, MySQL, Python, Power BI, GitHub |

## 2. Business Problem

E-commerce businesses generate large amounts of data through customer purchases, product sales, orders, payments, and returns.

However, raw data does not directly explain how the business is performing.

Businesses need to understand:
- How much revenue is generated?
- Which products and categories perform best?
- How do sales change over time?
- Which cities generate the highest sales?
- Which customers contribute the most sales?
- What is the distribution of order statuses?
- How much estimated profit is generated?
- What percentage of orders contain returned items?

This project analyzes these business questions to provide useful insights for better decision-making.

## 3. Project Objectives

- Analyze overall sales, orders, quantity, and estimated profit.
- Identify monthly sales trends.
- Find top-performing products and categories.
- Understand customer purchasing behavior.
- Analyze city-wise sales performance.
- Compare payment methods.
- Evaluate order status distribution.
- Calculate the return rate.
- Develop an interactive Power BI dashboard.

## 4. Dataset Description

The project uses multiple datasets containing customer, product, order, transaction, and return information.

### Dataset Files

| File Name | Description |
|---|---|
| customers.csv | Customer information |
| products.csv | Product details and categories |
| orders.csv | Order-level information |
| order_items.csv | Individual purchased items |
| returns.csv | Product return records |
| sales_analysis_flat.csv | Combined sales analysis dataset |

### Original Dataset Size

| Dataset | Records |
|---|---:|
| Customers | 1,800 |
| Products | 120 |
| Orders | 9,995 |
| Order Items | 16,129 |
| Returns | 887 |

The combined sales dataset contains 16,129 order-line records.

## 5. Tools and Technologies Used

### 5.1 Microsoft Excel – Data Exploration

Excel was used for initial data exploration and validation.

Activities performed:
- Opened and reviewed the datasets.
- Examined columns and data records.
- Understood the dataset structure.
- Performed initial data validation.

**File Used:** `Ecommerce_Sales_Analysis_Starter.xlsx`

### 5.2 MySQL – SQL Data Analysis

MySQL was used to import datasets and perform structured queries to answer business questions.

Activities performed:
- Imported `sales_analysis_flat.csv`.
- Imported `returns.csv`.
- Used SELECT statements to retrieve records.
- Applied WHERE conditions to filter data.
- Used GROUP BY and ORDER BY for analysis.
- Applied SUM, COUNT, AVG, and DISTINCT.
- Used JOIN operations to combine sales and return data.

**SQL Analysis Performed**

| Analysis | Business Purpose |
|---|---|
| Overall Sales Analysis | Understand total sales, orders, and profit |
| Monthly Sales Analysis | Identify monthly sales trends |
| Top 10 Products | Find best-performing products |
| Category-wise Sales | Compare product category performance |
| Payment Method Analysis | Understand payment preferences |
| Top 10 Customers | Identify high-value customers by sales |
| Order Status Analysis | Understand order distribution |
| Category-wise Profit | Compare estimated profit across categories |
| Return Rate Analysis | Measure orders containing returned items |
| City-wise Sales | Identify top-performing cities |

**SQL Files:**
- `01_schema.sql`
- `02_analysis_queries.sql`

### 5.3 Python – Data Analysis

Python was used to perform data analysis using Pandas and numerical calculations.

Activities performed:
- Loaded the dataset using Pandas.
- Inspected dataset structure and records.
- Analyzed order and customer information.
- Calculated net sales and estimated profit.
- Generated summary results.

**Libraries Used:**
- Pandas
- NumPy
- Matplotlib

**Python Files:**
- `analysis.py`
- `requirements.txt`
- `Ecommerce_Sales_Analysis.ipynb`

### 5.4 Power BI – Dashboard Development

Power BI was used to build an interactive dashboard for business performance monitoring.

Activities performed:
- Imported the processed sales dataset.
- Checked and adjusted data types.
- Created DAX measures.
- Developed KPI cards.
- Created charts and visualizations.
- Added interactive slicers.
- Designed the dashboard layout and formatting.

### 5.5 GitHub – Project Management

GitHub was used to organize and publish project files, including datasets, SQL scripts, Python code, Power BI files, and documentation.

## 6. Project Workflow

The project follows a structured data analytics workflow.

**Step 1 – Data Collection**

Collected customer, product, order, order item, and return datasets.

**Step 2 – Data Exploration in Excel**

Reviewed the datasets, understood their structure, and performed initial validation.

**Step 3 – SQL Analysis in MySQL**

Imported the sales and returns datasets and performed business analysis using SQL queries.

**Step 4 – Python Analysis**

Loaded the sales dataset into Python and calculated important sales, order, customer, and profit metrics.

**Step 5 – Power BI Dashboard**

Imported the processed dataset, created DAX measures, designed KPI cards, charts, and interactive slicers.

**Step 6 – GitHub Documentation**

Organized project files and uploaded the code, datasets, dashboard, and documentation to GitHub.

## 7. Power BI Dashboard

The Power BI dashboard provides a consolidated view of e-commerce business performance.

### 7.1 Key Performance Indicators (KPIs)

| KPI | Result |
|---|---:|
| Total Sales | ₹393.36 Million |
| Total Orders | 9,293 |
| Estimated Profit | ₹132.10 Million |
| Total Quantity | 37K |

### 7.2 Dashboard Visualizations

| Visualization | Chart Type | Purpose |
|---|---|---|
| Monthly Sales Trend | Line Chart | Analyze sales performance over time |
| Category-wise Sales Performance | Bar Chart | Compare sales across categories |
| Top 5 Products by Sales | Column Chart | Identify top-performing products |
| Total Sales by Order Status | Pie Chart | Understand sales distribution by order status |
| Total Sales by City | Map | Analyze geographical sales performance |

### 7.3 Interactive Slicers

The dashboard includes three interactive filters:

- **City:** Filter sales based on location.
- **Category:** Analyze individual product categories.
- **Payment Method:** Compare different payment methods.

These slicers allow users to explore the dashboard dynamically.

## 8. Key Analysis Results

| Metric | Result |
|---|---:|
| Total Orders | 9,293 |
| Total Customers | 1,789 |
| Net Sales | ₹39,33,63,648.44 |
| Estimated Profit | ₹13,21,01,235.01 |
| Total Quantity | 37K |
| Returned Orders | 782 |
| Return Rate | 8.41% |

## 9. Key Business Insights

The analysis helps understand different aspects of e-commerce business performance.

- **Sales Performance:** Overall sales analysis provides an understanding of revenue generated by the business.
- **Monthly Trends:** Monthly sales analysis helps identify changes in sales performance over time.
- **Product Performance:** Top product analysis identifies products contributing the most sales.
- **Category Performance:** Category-wise analysis compares the performance of different product categories.
- **Customer Analysis:** Customer-level sales analysis helps identify customers with higher purchase values.
- **Geographical Performance:** City-wise analysis highlights differences in sales across locations.
- **Order Analysis:** Order status analysis helps understand the distribution of order statuses.
- **Return Analysis:** Return rate analysis measures the proportion of orders containing returned items.
- **Profitability:** Estimated profit analysis helps understand the difference between net sales and product costs.

## 10. Important Metric Definitions

**Net Sales**

Line-level gross sales after discount, excluding shipping charges.

**Estimated Profit**

Calculated as:

`Estimated Profit = Net Sales - Total Cost`

**Total Orders**

Calculated using the distinct count of order IDs to avoid duplicate order counting.

**Return Rate**

Calculated as:

`Return Rate = (Returned Orders / Total Orders) × 100`

A returned order means an order containing at least one returned item.

### Important Data Considerations

- Cancelled orders are excluded from revenue and profit analysis.
- Order-level totals should not be summed after joining order items because they may be duplicated.
- Estimated profit is not accounting profit. It excludes overhead, marketing expenses, taxes, fees, and other additional business costs.
- Return rate is calculated using distinct orders containing at least one returned item.

## 11. Project Folder Structure

```text
ecommerce_sales_analytics_project/
│
├── data/
│   ├── raw/
│   │   ├── customers.csv
│   │   ├── products.csv
│   │   ├── orders.csv
│   │   ├── order_items.csv
│   │   └── returns.csv
│   │
│   └── processed/
│       └── sales_analysis_flat.csv
│
├── excel/
│   └── Ecommerce_Sales_Analysis_Starter.xlsx
│
├── sql/
│   ├── 01_schema.sql
│   └── 02_analysis_queries.sql
│
├── python/
│   ├── analysis.py
│   ├── requirements.txt
│   └── Ecommerce_Sales_Analysis.ipynb
│
├── powerbi/
│   ├── Ecommerce_Sales_Analysis.pbix
│   └── DAX_Measures_and_Model.txt
│
├── docs/
│   ├── PROJECT_DOCUMENTATION.md
│   └── DATA_DICTIONARY.md
│
└── README.md
```

## 12. Skills Demonstrated

- Data Exploration and Validation
- Microsoft Excel
- MySQL and SQL Queries
- Data Aggregation and Joins
- Python Data Analysis
- Pandas and NumPy
- Power BI Dashboard Development
- DAX Measures
- Data Visualization
- KPI Reporting
- Business Analysis
- GitHub and Project Documentation

## 13. Conclusion

The E-Commerce Sales Analysis project demonstrates a complete data analytics workflow, starting from raw data exploration and SQL analysis to Python-based analysis and interactive Power BI dashboard development.

By using multiple data analytics tools, the project transforms raw e-commerce data into meaningful business metrics and insights.

The final dashboard provides an interactive way to monitor sales performance, product performance, customer activity, geographical sales, order distribution, and estimated profitability.

This project demonstrates the practical application of data analytics tools, SQL querying, data visualization, and business problem-solving techniques to support data-driven business decisions.

---

**Project Name:** E-Commerce Sales Analysis  
**Author:** Tushar Manwatkar  
**Technologies:** Excel | MySQL | Python | Power BI | GitHub