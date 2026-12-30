# Customer Data Analysis

## Project Overview
Customer Data Analysis is an end-to-end data analytics project focused on understanding customer demographics, purchasing behaviour, product category performance, payment preferences, and shopping mall sales performance.

The project uses SQL, Python, and Power BI to transform raw retail transaction data into meaningful business insights and interactive dashboards.

## Business Objectives
- Analyze customer distribution by gender and age group.
- Identify top-performing product categories.
- Evaluate revenue and product sales performance.
- Understand customer payment preferences.
- Compare sales performance across shopping malls.
- Develop interactive dashboards to support business decisions.

## Dataset Description

The dataset contains **99,457 retail transaction records** with the following columns:

| Column | Description |
|---|---|
| invoice_no | Unique invoice number |
| customer_id | Customer identifier |
| gender | Customer gender |
| age | Customer age |
| category | Product category |
| quantity | Number of products purchased |
| price | Product price |
| payment_method | Payment method |
| invoice_date | Transaction date |
| shopping_mall | Shopping mall name |

## Tools & Technologies
- **MySQL:** Data validation and SQL analysis.
- **Python:** Data cleaning, exploration, and analysis.
- **Jupyter Notebook:** Python development environment.
- **Pandas & NumPy:** Data manipulation.
- **Matplotlib & Seaborn:** Data visualization.
- **Power BI:** Interactive dashboard development.

## Data Cleaning & Preparation
- Checked for missing values and duplicate records.
- Validated dataset structure and data types.
- Converted invoice dates into date format.
- Created revenue using quantity × price.
- Created age groups for demographic analysis.
- Exported the cleaned dataset for further analysis.

## Key Business Insights

### Overall Performance
- Total customers/transactions: 99,457
- Total products sold: 298,712
- Total revenue: 251,505,794.25
- Average transaction value: 2,528.79

### Gender Analysis
- Female customers accounted for 59.81% of transactions.
- Male customers accounted for 40.19%.
- Female customers contributed approximately 59.72% of total revenue.

### Age Group Analysis
- The 36–45 age group recorded the highest transaction count.
- The 36–45 age group generated the highest revenue.

### Category Analysis
- Clothing generated the highest revenue.
- Shoes and Technology were the next strongest categories.
- These three categories contributed approximately 94.8% of total revenue.

### Payment Analysis
- Cash was the most frequently used payment method.
- Cash contributed approximately 44.86% of total revenue.
- Credit cards contributed approximately 35.02%.

### Shopping Mall Analysis
- Mall of Istanbul recorded the highest revenue.
- Kanyon was the second-highest revenue-generating mall.

## Power BI Dashboards

The project contains four interactive dashboard pages:

1. **Sales Overview** – Revenue, transactions, products sold, and sales trends.
2. **Customer Demographics** – Gender and age group analysis.
3. **Category Analysis** – Product category revenue and sales performance.
4. **Payment & Mall Analysis** – Payment preferences and shopping mall performance.

## Project Structure

```text
Customer-Data-Analysis/
│
├── Dataset/
│   └── Customer_Data_Analysis_Final.csv
│
├── SQL/
│   └── Customer_Data_Analysis.sql
│
├── Python/
│   └── Customer_Data_Analysis_EDA.ipynb
│
├── PowerBI/
│   └── Customer_Data_Analysis.pbix
│
├── Dashboard_Screenshots/
│
├── Report/
│   └── Customer_Data_Analysis_Report.pdf
│
├── Presentation/
│   └── Customer_Data_Analysis_Presentation.pptx
│
└── README.md
```

*Note: Update the filenames and folders to match the files you actually upload.*

## Conclusion

This project demonstrates an end-to-end data analytics workflow, from data validation and SQL analysis to Python-based exploratory data analysis and interactive Power BI dashboards.

The findings provide insights into customer demographics, product performance, payment preferences, and shopping mall revenue, helping businesses make more informed, data-driven decisions.
