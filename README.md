
# Retail Sales Analytics

## Project Overview

An end-to-end retail sales analytics project designed to analyse sales performance, revenue, profitability, customer behaviour, product performance and regional trends using Python, MySQL and Power BI.

The project demonstrates the complete data analytics workflow, from data preprocessing and exploratory data analysis to database integration, business analysis and interactive dashboard development.

## Project Objectives

- Analyse overall sales and revenue performance.
- Identify top-performing products and categories.
- Evaluate monthly and quarterly revenue trends.
- Analyse customer segments and regional performance.
- Understand discount patterns and customer ratings.
- Develop an interactive business intelligence dashboard.

## Technologies Used

| Technology | Purpose |
|------------|---------|
| Python | Data processing and analysis |
| Pandas | Data manipulation and aggregation |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| MySQL | Database management and business analysis |
| Power BI | Interactive dashboard development |
| DAX | KPI calculations |
| Jupyter Notebook | Exploratory data analysis |
| VS Code | Project development |
| Git & GitHub | Version control and project documentation |

## Dataset Overview

The project uses a community-published Flipkart-labelled retail sales dataset.

- Total records: 1,000
- Total columns: 26
- Time period: February 2024 – February 2025
- Product categories: 5
- Customer segments: 3
- Regions: 4

The dataset includes order details, product categories, pricing, quantities, revenue, discounts, profit, payment methods and customer ratings.

## Project Workflow

### 1. Data Cleaning and Preprocessing

- Imported the dataset using Pandas.
- Examined data structure and data types.
- Checked missing values and duplicate records.
- Processed date-related columns.
- Validated sales and profitability metrics.

### 2. Exploratory Data Analysis (Python)

Performed analysis covering:

- Monthly revenue trends
- Category-wise revenue
- Product performance
- Profitability analysis
- Customer segmentation
- Regional sales performance
- Payment method analysis
- Discount analysis
- Customer rating analysis
- Correlation analysis

Generated visualizations and exported analytical results into CSV files.

### 3. SQL Analysis (MySQL)

- Created a MySQL database and sales table.
- Imported 1,000 sales records.
- Validated data quality and consistency.
- Developed SQL queries to answer business questions.

SQL concepts used:

- Aggregate functions
- GROUP BY
- ORDER BY
- HAVING
- WHERE
- LIMIT
- Date functions
- Calculated expressions
- Data validation queries

### 4. Power BI Dashboard

Connected Power BI to the MySQL database and developed an interactive sales performance dashboard.

Dashboard features:

- Six business KPI cards
- Monthly revenue trend
- Revenue by product category
- Revenue by region
- Revenue by customer segment
- Interactive year, category and region filters
- DAX-based measures

## Dashboard Preview

![Retail Sales Dashboard](./dashboard/dashboard_preview.png)

## Key Performance Indicators

| KPI | Value |
|-----|-------|
| Total Orders | 1,000 |
| Total Units Sold | 3,097 |
| Gross Revenue | ₹75,213,112.74 |
| Total Discount | ₹13,238,988.34 |
| Net Revenue | ₹61,974,124.61 |
| Reported Profit | ₹15,042,622.55 |
| Average Order Value | ₹75,213.11 |
| Average Customer Rating | 3.01 / 5 |

## Key Business Insights

- Electronics generated the highest category revenue.
- July 2024 recorded the highest monthly revenue.
- Educational Book was the leading product by revenue and quantity sold.
- North generated the highest regional revenue.
- Wholesale was the highest revenue-generating customer segment.
- Wallet payments generated the highest total revenue.
- UPI recorded the highest number of orders.
- Net Banking recorded the highest average order value.
- Bedsheet achieved the highest average product rating.
- Hair Dryer recorded the lowest average product rating.

## Dataset Limitations

- The dataset is community-published and its original transaction provenance has not been independently verified.
- The reported profit margin is approximately 20% across records, limiting meaningful profitability comparisons.
- Discount analysis identifies associations rather than causal relationships.
- The first and last months may represent partial reporting periods.
- A minor rounding difference exists between reported net revenue and calculated gross revenue minus discounts.

## Project Structure

Retail_Sales_Analytics/
├── data/
├── notebooks/
│   └── analysis.ipynb
├── scripts/
├── sql/
│   └── retail_sales_analysis.sql
├── dashboard/
│   ├── Retail_Sales_Dashboard.pbix
│   └── dashboard_preview.png
└── README.md

## Skills Demonstrated

- Data Cleaning
- Exploratory Data Analysis
- Python Programming
- SQL Query Development
- Database Integration
- Data Visualization
- Business Intelligence
- DAX
# Retail Sales Analytics

## Project Overview

An end-to-end retail sales analytics project designed to analyse sales performance, revenue, profitability, customer behaviour, product performance and regional trends using Python, MySQL and Power BI.

The project demonstrates the complete data analytics workflow, from data preprocessing and exploratory data analysis to database integration, business analysis and interactive dashboard development.

## Project Objectives

- Analyse overall sales and revenue performance.
- Identify top-performing products and categories.
- Evaluate monthly and quarterly revenue trends.
- Analyse customer segments and regional performance.
- Understand discount patterns and customer ratings.
- Develop an interactive business intelligence dashboard.

## Technologies Used

| Technology | Purpose |
|------------|---------|
| Python | Data processing and analysis |
| Pandas | Data manipulation and aggregation |
| NumPy | Numerical calculations |
| Matplotlib | Data visualization |
| Seaborn | Statistical visualization |
| MySQL | Database management and business analysis |
| Power BI | Interactive dashboard development |
| DAX | KPI calculations |
| Jupyter Notebook | Exploratory data analysis |
| VS Code | Project development |
| Git & GitHub | Version control and project documentation |

## Dataset Overview

The project uses a community-published Flipkart-labelled retail sales dataset.

- Total records: 1,000
- Total columns: 26
- Time period: February 2024 – February 2025
- Product categories: 5
- Customer segments: 3
- Regions: 4

The dataset includes order details, product categories, pricing, quantities, revenue, discounts, profit, payment methods and customer ratings.

## Project Workflow

### 1. Data Cleaning and Preprocessing

- Imported the dataset using Pandas.
- Examined data structure and data types.
- Checked missing values and duplicate records.
- Processed date-related columns.
- Validated sales and profitability metrics.

### 2. Exploratory Data Analysis (Python)

Performed analysis covering:

- Monthly revenue trends
- Category-wise revenue
- Product performance
- Profitability analysis
- Customer segmentation
- Regional sales performance
- Payment method analysis
- Discount analysis
- Customer rating analysis
- Correlation analysis

Generated visualizations and exported analytical results into CSV files.

### 3. SQL Analysis (MySQL)

- Created a MySQL database and sales table.
- Imported 1,000 sales records.
- Validated data quality and consistency.
- Developed SQL queries to answer business questions.

SQL concepts used:

- Aggregate functions
- GROUP BY
- ORDER BY
- HAVING
- WHERE
- LIMIT
- Date functions
- Calculated expressions
- Data validation queries

### 4. Power BI Dashboard

Connected Power BI to the MySQL database and developed an interactive sales performance dashboard.

Dashboard features:

- Six business KPI cards
- Monthly revenue trend
- Revenue by product category
- Revenue by region
- Revenue by customer segment
- Interactive year, category and region filters
- DAX-based measures

## Dashboard Preview
![Retail Sales Dashboard](dashboard/dashboard_preview.png)

## Key Performance Indicators

| KPI | Value |
|-----|-------|
| Total Orders | 1,000 |
| Total Units Sold | 3,097 |
| Gross Revenue | ₹75,213,112.74 |
| Total Discount | ₹13,238,988.34 |
| Net Revenue | ₹61,974,124.61 |
| Reported Profit | ₹15,042,622.55 |
| Average Order Value | ₹75,213.11 |
| Average Customer Rating | 3.01 / 5 |

## Key Business Insights

- Electronics generated the highest category revenue.
- July 2024 recorded the highest monthly revenue.
- Educational Book was the leading product by revenue and quantity sold.
- North generated the highest regional revenue.
- Wholesale was the highest revenue-generating customer segment.
- Wallet payments generated the highest total revenue.
- UPI recorded the highest number of orders.
- Net Banking recorded the highest average order value.
- Bedsheet achieved the highest average product rating.
- Hair Dryer recorded the lowest average product rating.

## Dataset Limitations

- The dataset is community-published and its original transaction provenance has not been independently verified.
- The reported profit margin is approximately 20% across records, limiting meaningful profitability comparisons.
- Discount analysis identifies associations rather than causal relationships.
- The first and last months may represent partial reporting periods.
- A minor rounding difference exists between reported net revenue and calculated gross revenue minus discounts.

## Project Structure

Retail_Sales_Analytics/
├── data/
├── notebooks/
│   └── analysis.ipynb
├── scripts/
├── sql/
│   └── retail_sales_analysis.sql
├── dashboard/
│   ├── Retail_Sales_Dashboard.pbix
│   └── dashboard_preview.png
└── README.md

## Skills Demonstrated

- Data Cleaning
- Exploratory Data Analysis
- Python Programming
- SQL Query Development
- Database Integration
- Data Visualization
- Business Intelligence
- DAX
- Dashboard Development
- Analytical Problem Solving

## Future Enhancements

- Automated ETL pipeline using Python.
- Automated database updates.
- Sales forecasting using machine learning.
- Automated dashboard refresh.
- API-based data integration.

## Conclusion

This project demonstrates an end-to-end approach to transforming retail sales data into meaningful business insights through Python, SQL and Power BI.

The combination of data processing, database management and interactive visualization provides a structured approach to data-driven business analysis.

- Dashboard Development
- Analytical Problem Solving

## Future Enhancements

- Automated ETL pipeline using Python.
- Automated database updates.
- Sales forecasting using machine learning.
- Automated dashboard refresh.
- API-based data integration.

## Conclusion

This project demonstrates an end-to-end approach to transforming retail sales data into meaningful business insights through Python, SQL and Power BI.

The combination of data processing, database management and interactive visualization provides a structured approach to data-driven business analysis.
