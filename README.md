# 🛍 Sales Store Data Cleaning & Analysis (SQL Project)

## 📌 Overview
This project focuses on **data cleaning, transformation, and analysis** of a fictional **store sales dataset** using **PostgreSQL**.  
It follows an **end-to-end approach**:
1. Creating and populating a database
2. Cleaning and standardizing the dataset
3. Performing **business-driven SQL analyses**
4. Deriving **insights to improve decision-making**

The dataset contains **sales transactions**, customer details, product details, payment information, and order statuses.

---

## 📂 Project Structure

---

## 🎯 Objectives
- Remove **duplicate** and **null** records
- Standardize column names and data formats
- Perform **exploratory analysis** to answer business questions
- Provide **KPIs & insights** to guide operational decisions

---

## 🛠 SQL Features Used
- **Data Definition Language (DDL)** → CREATE, ALTER
- **Data Manipulation (DML)** → SELECT, INSERT, UPDATE, DELETE
- **CTEs** for deduplication
- **Aggregate functions**: `SUM()`, `COUNT()`, `ROUND()`
- **String & date functions**: `TO_CHAR()`, `EXTRACT()`
- **CASE statements** for categorization
- **Grouping & Ordering** for analysis

---

## 🧹 Data Cleaning Steps
1. **Creating Database & Table**
   - Database: `Store`
   - Table: `sales_store_info` (transaction details)
2. **Removing Duplicates**
   - Using CTE with `ROW_NUMBER()` to keep only latest unique transaction IDs
3. **Renaming Columns**
   - `quantiy` → `quantity`
   - `prce` → `price`
4. **Handling Null Values**
   - Dropping rows with missing transaction IDs or critical info
   - Fixing missing customer details for specific transactions
5. **Standardizing Data**
   - Gender: `'Male'`/`'Female'` → `'M'`/`'F'`
   - Payment mode: `'CC'` → `'Credit Card'`

---

## 📊 Business Questions & SQL Insights

### 1️⃣ Top 5 Most Selling Products by Quantity
- **Why?** → Identify high-demand products  
- **Result:** Helps in **stock prioritization** & **targeted promotions**

### 2️⃣ Most Frequently Cancelled Products
- **Why?** → Understand & reduce cancellation rates  
- **Impact:** Improve **quality** or **catalog listing**

### 3️⃣ Peak Order Times (Time of Day Analysis)
- **Why?** → Optimize staffing & promotions during peak hours

### 4️⃣ Top 5 Highest Spending Customers
- **Why?** → Identify VIP customers for loyalty programs

### 5️⃣ Highest Revenue by Product Category
- **Why?** → Focus on best-performing categories

### 6️⃣ Return & Cancellation Rate per Category
- **Why?** → Detect dissatisfaction trends

### 7️⃣ Most Preferred Payment Mode
- **Why?** → Prioritize popular payment integrations

### 8️⃣ Age Group Spending Behavior
- **Why?** → Plan **age-targeted marketing campaigns**

### 9️⃣ Monthly Sales Trend
- **Why?** → Detect seasonality & sales growth patterns

### 🔟 Gender-Based Category Preferences
- **Why?** → Execute gender-driven product marketing

---

## 📈 Business Impact
This analysis can:
- Improve **inventory management**
- Refine **marketing strategies**
- Boost **customer experience**
- Reduce **returns & cancellations**
- Increase **revenue** through **data-backed decisions**
