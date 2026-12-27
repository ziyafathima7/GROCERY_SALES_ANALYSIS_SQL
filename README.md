# Grocery Sales Analysis Using SQL

## Project Overview
This project focuses on analysing grocery sales data using **MySQL** to understand sales performance, customer purchasing behaviour, product performance, and employee performance.

The objective is to extract meaningful business insights from sales data and provide recommendations to support better business decisions.

## Tools & Technologies
- MySQL
- MySQL Workbench
- SQL

## Dataset Overview
The dataset was obtained from Kaggle.

**Original Dataset:** 7 tables

Due to importing issues, I successfully imported and used four tables for this analysis:

| Table Name | Records |
|---|---:|
| Customers | 4,899 |
| Employees | 23 |
| Products | 452 |
| Sales | 4,948 |
| **Total** | **10,322** |

## Database Relationships
The following relationships were established:

- Customers and Sales – CustomerID
- Employees and Sales – EmployeeID / Salesperson
- Products and Sales – ProductID

Primary keys and foreign keys were used to establish relationships between the tables.

## Data Cleaning
The following data preparation steps were performed:

- Checked for missing values.
- Removed unnecessary spaces using `TRIM()`.
- Checked date formats.
- Corrected the `TotalPrice` column, as the original values were zero.
- Calculated total price using product price, quantity, and discount.

## SQL Analysis
Performed 20 SQL queries using different SQL concepts and functions, including:

- Aggregate Functions
- GROUP BY
- ORDER BY
- JOIN
- COUNT()
- SUM()
- AVG()
- MAX() and MIN()

### Key Analysis Performed
1. Total Sales Revenue
2. Total Transactions
3. Top 5 Products by Revenue
4. Employee Performance Analysis
5. Monthly Sales Analysis
6. Top 5 Customers by Spending
7. Most Sold Products by Quantity
8. Discount Analysis

## Key Business Insights

- Total sales revenue: **3,184,073.16**
- Total transactions: **4,948**
- Highest revenue-generating product: **Barramundi (26,085.17)**
- Highest quantity sold: **Tea - English Breakfast (326 units)**
- Top-performing employee: **Warren Bartlett (166,704.75)**
- Highest-spending customer: **Latisha Luna (3,655.96)**
- Highest monthly revenue: **March (783,056.82)**

## Business Recommendations

- Maintain sufficient stock of popular products.
- Study the sales strategies of top-performing employees.
- Use discounts strategically to encourage purchases while maintaining profitability.

## Conclusion
This project provided practical experience in database creation, data importing, data cleaning, establishing table relationships, and SQL-based data analysis.

It also helped me understand how SQL can be used to identify business patterns and generate meaningful insights from real-world sales data.

## Dataset Source
[Kaggle – Grocery Sales Dataset](https://www.kaggle.com/datasets/andrexibiza/grocery-sales-dataset/data)

---

**Project:** Grocery Sales Analysis  
**Category:** Data Analytics | SQL
