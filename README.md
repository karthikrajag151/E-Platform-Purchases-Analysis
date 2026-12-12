# E-Platform-Purchases-Analysis# 📚 E-Learning Platform Purchases Analysis Using MySQL

## 📌 Project Overview

This project focuses on analyzing an E-Learning Platform's purchase data using **MySQL** to understand sales performance, learner purchasing behavior, and course category performance.

The objective is to design a relational database, perform SQL-based data exploration, and generate meaningful business insights using joins, aggregate functions, subqueries, Common Table Expressions (CTEs), CASE expressions, and views.

This project demonstrates my practical SQL skills and my ability to transform raw transactional data into meaningful information that supports business decision-making.

## 🎯 Business Objectives

The management team of an online learning platform wants to understand:

- Overall sales performance and revenue trends.
- Learner purchasing behavior and spending patterns.
- Most popular courses based on purchase quantity.
- Revenue contribution from different course categories.
- Learners with higher purchasing activity.
- Courses that have never been purchased.
- Monthly sales and transaction trends.

## 🗂️ Database Description

**Database Name:** `elearning_db`

The project consists of three relational tables:

### 1. Learners Table
Stores information about learners registered on the platform.

| Column | Description |
|---|---|
| learner_id | Unique learner identifier (Primary Key) |
| full_name | Learner's full name |
| country | Learner's country |

### 2. Courses Table
Stores information about the courses offered by the platform.

| Column | Description |
|---|---|
| course_id | Unique course identifier (Primary Key) |
| course_name | Name of the course |
| category | Course category |
| unit_price | Price of the course |

### 3. Purchases Table
Stores transactional information about course purchases.

| Column | Description |
|---|---|
| purchase_id | Unique purchase identifier (Primary Key) |
| learner_id | Learner identifier (Foreign Key) |
| course_id | Course identifier (Foreign Key) |
| quantity | Number of courses purchased |
| purchase_date | Date of purchase |

**Sample Dataset:**
- 6 Learners
- 6 Courses
- 9 Purchase Records

## 🛠️ Tools & Technologies

- **Database:** MySQL
- **Language:** SQL
- **Platform:** MySQL Workbench
- **Version Control:** Git & GitHub

## 💻 SQL Concepts & Techniques Used

### 1. Database Design & Data Entry
- Created a relational database using `CREATE DATABASE`.
- Created three tables using `CREATE TABLE`.
- Defined Primary Keys and Foreign Keys.
- Applied appropriate data types.
- Used CHECK constraints to ensure purchase quantity is greater than zero.
- Inserted sample records using `INSERT INTO`.

### 2. Data Exploration Using Joins
Used different types of joins to combine learner, course, and purchase information.

- INNER JOIN – Retrieved matching learner, course, and purchase records.
- LEFT JOIN – Explored courses and their associated purchase records.
- RIGHT JOIN – Retrieved purchase records along with learner information.

Calculated total purchase amounts and formatted currency values to two decimal places.

### 3. Core Analytical Queries

Performed business analysis using SQL aggregate functions and filtering techniques.

- **Learner Spending Analysis:** Calculated total spending for each learner along with their country.
- **Top 3 Popular Courses:** Identified the most purchased courses based on quantity.
- **Category Performance:** Calculated total revenue and the number of unique learners for each category.
- **Multi-Category Purchases:** Identified learners who purchased courses from multiple categories.
- **Unpurchased Courses:** Identified courses without any purchase records.

### 4. Subqueries & Correlated Subqueries

Used advanced SQL techniques to answer complex business questions.

- Identified learners whose total spending was above the average learner spending.
- Retrieved courses priced higher than ANY course in the Beginner category.
- Identified learners whose spending was higher than the average spending of learners in their respective countries.

### 5. CTE & CASE Expressions

- Used a Common Table Expression (CTE) to calculate total spending per learner and identify learners spending above ₹10,000.
- Applied CASE expressions to classify learners based on their spending:

| Spending Range | Learner Classification |
|---|---|
| Above ₹15,000 | High Value |
| ₹8,000–₹15,000 | Medium Value |
| Below ₹8,000 | Low Value |

### 6. NULL Handling

Used `COALESCE()` to handle NULL values and display zero for courses without purchase records.

### 7. Views

Created a SQL view named `category_performance_view` containing:

- Course Category
- Total Revenue
- Number of Purchases
- Average Revenue Per Purchase

This view simplifies the process of retrieving category-level performance information.

### 8. Monthly Sales Analysis

Used `DATE_FORMAT()` to group purchase transactions by month and calculate:

- Total Transactions
- Total Quantity Sold
- Monthly Revenue

## 📊 Key Business Insights

Based on the sample dataset and SQL analysis:

1. **Course Performance:** Advanced and Intermediate courses contribute to platform revenue through multiple purchases. Identifying high-performing courses helps management prioritize promotional activities.

2. **Learner Spending Behavior:** Learners demonstrate different purchasing patterns. Spending-based classification helps identify high-value, medium-value, and low-value learners.

3. **Category Performance:** Category-level revenue and unique learner analysis help identify categories that attract more customers and generate higher revenue.

4. **Monthly Sales Trends:** Monthly transaction and revenue analysis helps management understand changes in purchasing activity over time.

5. **Course Opportunities:** Courses without purchase records represent potential opportunities for targeted marketing, improved course visibility, or promotional offers.

*Note: These observations are based on the sample records used in this project, not a complete real-world e-learning business dataset.*

## 💡 Business Recommendations

- Focus marketing campaigns on top-performing courses and categories.
- Introduce personalized discounts and course bundles to encourage repeat purchases.
- Develop targeted engagement strategies for low-value learners.
- Promote courses with no purchase history through special offers and improved visibility.
- Monitor monthly revenue and transaction trends to support future sales planning.
- Use learner spending patterns to develop customer retention strategies.

## 📁 Project Structure

```text
E-Learning-Platform-Purchases-Analysis/
│
├── E-Learning Platform Purchases Analysis.sql
│
└── README.md
```

## 🚀 How to Run This Project

1. Download or clone this repository.
2. Open MySQL Workbench.
3. Open the `.sql` file.
4. Execute the complete SQL script.
5. The database `elearning_db` will be created with the required tables and sample records.
6. Execute individual analytical queries to explore the results.
7. Retrieve the category performance results using:

```sql
SELECT * FROM category_performance_view;
```

## 📚 Skills Demonstrated

- Relational Database Design
- SQL Data Definition Language (DDL)
- SQL Data Manipulation Language (DML)
- INNER JOIN, LEFT JOIN, RIGHT JOIN
- Aggregate Functions
- GROUP BY, HAVING, ORDER BY
- Subqueries and Correlated Subqueries
- ANY Operator
- Common Table Expressions (CTEs)
- CASE Expressions
- NULL Handling
- SQL Views
- Date Functions
- Business Data Analysis
- Data Interpretation

## 🎓 Project Learning Outcomes

Through this project, I gained practical experience in designing relational databases, writing SQL queries, analyzing transactional data, and solving business problems using SQL.

I also improved my understanding of how database querying and analytical techniques can help businesses evaluate sales performance, understand customer behavior, and make data-driven decisions.

## 👨‍💻 About Me

I am an **Aspiring Data Analyst** passionate about working with data, exploring business problems, and developing analytical solutions.

I am continuously improving my skills in Excel, SQL, Power BI, and data visualization while building practical projects for my data analytics portfolio.

**Thank you for visiting my project!**

