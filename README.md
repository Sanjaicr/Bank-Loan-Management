# 🏦 Bank Loan Management System (SQL Project)

## 📋 Overview
The **Bank Loan Management System** is a comprehensive SQL-based project designed to manage banking operations such as **branches, managers, employees, customers, loan schemes, accounts, collateral, and repayments**.  
It demonstrates **real-world database design**, **data relationships**, and **advanced SQL features** like **views**, **stored procedures**, **aggregate functions**, and **window functions**.

---

## 🗃️ Database Structure

### 🔹 1. Managers
- Stores manager details who oversee branches.
- **Primary Key:** `Manager_ID`

### 🔹 2. Branch
- Contains branch contact and location information.
- Linked to `Managers` via `Manager_ID`.

### 🔹 3. Employees
- Stores employee details.
- Linked to both `Managers` and `Branch`.

### 🔹 4. Customer_Details
- Records customer information including contact and branch association.

### 🔹 5. Loan_Schemes
- Contains different loan products, eligibility, interest rates, and maturity details.
- Linked to `Employees`.

### 🔹 6. Collateral
- Details customer-submitted assets used for securing loans.

### 🔹 7. Account_Details
- Stores customer account information including balance and account type.

### 🔹 8. Customer_Loan_Details
- Junction table mapping customers to their respective loans and branches.

### 🔹 9. Repayment
- Tracks repayments, payment methods, and outstanding balances.

---

## ⚙️ Key Features
- ✅ Relational schema with **9 interlinked tables**  
- ✅ **Data Insertion** for managers, employees, customers, and loans  
- ✅ **Views** for business analysis and reporting  
- ✅ **Stored Procedures** for:
  - Ranking top-paying customers  
  - Calculating outstanding loans  
  - Finding high-risk branches  
  - Generating financial summaries  
- ✅ **Complex SQL queries** for aggregation, joins, window functions, and subqueries  

---

## 🧠 Sample Queries
- List customers who pledged collateral but haven’t made repayments.
- Find the branch with the **highest total loan disbursed**.
- Display top 5 customers with the **highest repayment**.
- Rank customers based on **total repaid amount**.
- Identify **employees managing multiple loan schemes**.

---

## 🧩 Example Stored Procedures
| Procedure Name | Description |
|----------------|-------------|
| `CountOfEmployeesLoanScheme()` | Finds employees managing more than one loan type |
| `HighestTotalRepayment()` | Displays top N customers based on total repayments |
| `HighestLoanDefaultRisk()` | Identifies branch with highest default ratio |
| `MaxiNumberOfCustomer()` | Finds loan scheme with maximum customers |
| `CollateralGraterThanOutstandingAmt()` | Finds customers whose collateral exceeds outstanding amount |

---

## 📊 Example Views
| View Name | Description |
|------------|-------------|
| `CustomerReport` | Displays customer name, branch, loan, and outstanding amount |
| `CustomerFinancialSummary` | Shows balance, loans, and total repayment per customer |
| `Rank_of_Total_Loan_Disbursed` | Ranks branches based on total loan disbursed |
| `Total_Asset_Branch_Wise` | Displays total collateral value branch-wise |

---

## 🚀 How to Run  
1. Open **MySQL Workbench** or any SQL client.
2. Create a new database:
   CREATE DATABASE Bank_Loan_Management;
   USE Bank_Loan_Management;
   
   CREATE DATABASE Bank_Loan_Management;
   USE Bank_Loan_Management;
