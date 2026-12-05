# WEEK 3 — DAY 07
# FINAL PRACTICAL ASSESSMENT
## Basic and Logical Formulas in Microsoft Excel

**Total Marks:** 100  
**Assessment Type:** 100% Practical  
**Software:** Microsoft Excel 2021  
**Level:** Undergraduate / Beginner to Intermediate  
**Time Allocation:** 2 Hours

---

## 1. Assessment Objectives

This assessment evaluates the ability to:

- Perform business calculations using Excel formulas.
- Apply logical conditions using IF, AND, OR and IFS.
- Classify business transactions and employee performance.
- Perform conditional calculations using SUMIF, SUMIFS, COUNTIF, COUNTIFS and AVERAGEIFS.
- Handle calculation errors using IFERROR.
- Integrate multiple Excel functions into business-oriented formulas.
- Interpret numerical results and communicate business insights.

## 2. General Instructions

1. Create a new workbook named `Week3_Final_Practical_Assessment.xlsx`.
2. Use separate worksheets for each section.
3. All calculations must be performed using Excel formulas.
4. Do not manually enter calculated results.
5. Apply appropriate currency and percentage formatting.
6. Use absolute and relative references wherever appropriate.
7. Ensure formulas are copied correctly across all applicable records.
8. Verify your results before submitting the workbook.
9. Keep your datasets organised and worksheets properly named.

---

# SECTION A — BASIC FORMULA OPERATIONS

**Maximum Marks: 15**

### Business Scenario: Retail Sales Calculation

A retail company wants to calculate its revenue, cost and profit from different product transactions.

Create a worksheet named `Sales_Data`.

### Dataset

| Order ID | Product | Units Sold | Unit Price | Unit Cost |
|---|---|---:|---:|---:|
| ORD001 | Laptop | 5 | 50,000 | 42,000 |
| ORD002 | Mouse | 20 | 500 | 300 |
| ORD003 | Keyboard | 10 | 1,200 | 800 |
| ORD004 | Laptop | 3 | 50,000 | 43,000 |
| ORD005 | Monitor | 8 | 12,000 | 9,500 |
| ORD006 | Mouse | 15 | 500 | 320 |
| ORD007 | Keyboard | 12 | 1,200 | 850 |
| ORD008 | Monitor | 5 | 12,000 | 9,000 |

### Task 1 — Calculate Transaction Values

Add the following three columns:

1. **Total Revenue** = Units Sold × Unit Price
2. **Total Cost** = Units Sold × Unit Cost
3. **Profit** = Total Revenue − Total Cost

**Marks: 9**

### Task 2 — Calculate Financial KPIs

Calculate:

1. Grand Total Revenue.
2. Grand Total Cost.
3. Grand Total Profit.
4. Overall Profit Margin.

Use the formula:

Profit Margin = Total Profit / Total Revenue

Format the final result as a percentage.

**Marks: 6**

---

# SECTION B — IF, AND AND OR

**Maximum Marks: 20**

### Business Scenario: Retail Order Classification

Continue working in the `Sales_Data` worksheet.

Add two columns:

- Order Classification
- Management Attention

### Task 1 — Order Classification

An order is classified as **Premium Order** when BOTH conditions are satisfied:

1. Total Revenue is greater than or equal to ₹50,000.
2. Profit is greater than or equal to ₹15,000.

Otherwise, classify it as **Standard Order**.

**Requirements:**
- Use IF().
- Use AND().
- Apply the formula to all eight transactions.

**Marks: 10**

### Task 2 — Management Attention

Management wants to review an order if AT LEAST ONE of these conditions is satisfied:

1. Units Sold are greater than or equal to 15.
2. Profit Margin is below 15%.

Otherwise, classify the order as **Normal**.

**Requirements:**
- Use IF().
- Use OR().
- Apply the formula to all eight transactions.

**Marks: 10**

---

# SECTION C — IFS AND ADVANCED CLASSIFICATION

**Maximum Marks: 15**

### Business Scenario: Employee Performance Grading

Create a new worksheet named `Employee_Grading`.

### Dataset

| Employee | Annual Sales | Satisfaction |
|---|---:|---:|
| Rahul | 9,50,000 | 95% |
| Priya | 8,00,000 | 88% |
| Amit | 6,50,000 | 92% |
| Neha | 5,00,000 | 85% |
| Karan | 3,50,000 | 90% |
| Sneha | 2,50,000 | 80% |
| Rohit | 1,50,000 | 75% |
| Pooja | 7,50,000 | 96% |

### Task 1 — Performance Category

Classify employees according to their annual sales:

| Annual Sales | Category |
|---|---|
| ≥ ₹8,00,000 | Excellent |
| ≥ ₹6,00,000 | Very Good |
| ≥ ₹4,00,000 | Good |
| ≥ ₹2,00,000 | Average |
| Below ₹2,00,000 | Poor |

**Requirements:**
- Use IFS().
- Arrange conditions in descending order.
- Provide the appropriate category for every employee.

**Marks: 8**

### Task 2 — Management Recognition

An employee receives **Recognition** when:

1. Annual Sales are greater than or equal to ₹6,00,000.
2. AND at least one of the following is true:
   - Satisfaction is greater than or equal to 90%.
   - Annual Sales are greater than or equal to ₹9,00,000.

Otherwise, classify the employee as **No Recognition**.

**Requirements:**
- Use IF().
- Combine AND() and OR().
- Apply the formula to all employees.

**Marks: 7**

---

# SECTION D — CONDITIONAL AGGREGATION

**Maximum Marks: 25**

### Business Scenario: Regional Sales Analysis

Create a new worksheet named `Regional_Analysis`.

### Dataset

| Order ID | Branch | Product | Salesperson | Revenue |
|---|---|---|---|---:|
| ORD001 | Dhanbad | Laptop | Rahul | 50,000 |
| ORD002 | Ranchi | Mouse | Priya | 5,000 |
| ORD003 | Dhanbad | Laptop | Rahul | 45,000 |
| ORD004 | Bokaro | Keyboard | Amit | 12,000 |
| ORD005 | Ranchi | Laptop | Rahul | 60,000 |
| ORD006 | Dhanbad | Mouse | Priya | 8,000 |
| ORD007 | Bokaro | Laptop | Rahul | 55,000 |
| ORD008 | Ranchi | Keyboard | Amit | 15,000 |
| ORD009 | Dhanbad | Keyboard | Rahul | 18,000 |
| ORD010 | Bokaro | Mouse | Priya | 4,000 |

### Task 1 — Branch Revenue Analysis

Calculate total revenue generated by:

1. Dhanbad.
2. Ranchi.
3. Bokaro.

**Required Function:** SUMIF()

**Marks: 5**

### Task 2 — Multiple-Condition Revenue Analysis

Calculate total revenue where:

1. Salesperson = Rahul AND Product = Laptop.
2. Branch = Dhanbad AND Product = Keyboard.

**Required Function:** SUMIFS()

**Marks: 5**

### Task 3 — Transaction Counting

Calculate:

1. Number of transactions where Branch = Dhanbad AND Salesperson = Rahul.
2. Number of transactions where Revenue is greater than ₹10,000.
3. Number of transactions where Product = Laptop AND Revenue is greater than ₹50,000.

**Required Functions:** COUNTIF(), COUNTIFS()

**Marks: 5**

### Task 4 — Average Revenue Analysis

Calculate:

1. Average revenue for Rahul in Dhanbad.
2. Average revenue for Laptop sales in Ranchi.

**Required Function:** AVERAGEIFS()

**Marks: 5**

### Task 5 — Business Interpretation

Answer the following questions based on your calculations:

1. Which branch generated the highest revenue?
2. Which salesperson generated the highest revenue overall?

Support your answers with the calculated figures.

**Marks: 5**

---

# SECTION E — IFERROR AND INTEGRATED FORMULAS

**Maximum Marks: 15**

### Business Scenario: Employee Incentive and Performance System

Create a worksheet named `Incentive_Analysis`.

### Dataset

| Employee | Revenue | Target | Transactions |
|---|---:|---:|---:|
| Rahul | 95,000 | 80,000 | 5 |
| Priya | 75,000 | 80,000 | 3 |
| Amit | 1,20,000 | 1,00,000 | 0 |
| Neha | 60,000 | 70,000 | 4 |
| Karan | 1,50,000 | 1,20,000 | 6 |
| Sneha | 90,000 | 90,000 | 0 |
| Rohit | 45,000 | 60,000 | 2 |
| Pooja | 1,10,000 | 1,00,000 | 5 |

### Task 1 — Target Achievement

Create a column named `Target Status`.

Business rules:

- Revenue ≥ Target → Achieved.
- Otherwise → Not Achieved.

**Required Function:** IF()

**Marks: 4**

### Task 2 — Incentive Calculation

Create a column named `Incentive`.

Business rules:

- Target achieved AND Revenue ≥ ₹1,00,000 → ₹5,000.
- Otherwise, if target achieved → ₹3,000.
- Target not achieved → ₹0.

**Required Functions:** IFS(), AND() or a suitable combination of logical functions.

**Marks: 5**

### Task 3 — Average Revenue per Transaction

Create a column named `Average Revenue`.

Calculate:

Average Revenue = Revenue / Transactions

Some employees have zero transactions.

Use IFERROR() to display `No Transactions` instead of a calculation error.

**Required Function:** IFERROR()

**Marks: 3**

### Task 4 — Summary KPIs

Calculate:

1. Total Incentive Payout.
2. Number of Employees Who Achieved Their Targets.
3. Average Revenue per Transaction across employees, excluding employees with zero transactions.

Use suitable Excel functions.

**Marks: 3**

---

# SECTION F — BUSINESS ANALYSIS

**Maximum Marks: 10**

### Business Scenario: Management Performance Report

Continue working with your `Incentive_Analysis` worksheet.

Use your existing dataset and calculations to answer the following business questions.

### Task 1 — Highest Revenue Employee

Identify the employee who generated the highest revenue.

Provide the employee's name and revenue.

**Marks: 2**

### Task 2 — Highest Incentive Recipient

Identify the employee or employees who received the highest incentive.

Account for situations where multiple employees have the same highest incentive.

**Marks: 2**

### Task 3 — Employees Failing to Achieve Targets

Calculate the number of employees who did not achieve their targets.

**Marks: 2**

### Task 4 — Revenue from Successful Employees

Calculate the total revenue generated by employees who achieved their targets.

**Marks: 2**

### Task 5 — Target Achievement Percentage

Calculate the percentage of employees who achieved their targets.

Use:

Achievement Rate = (Employees Achieving Target / Total Employees) × 100

Format the result as a percentage.

**Marks: 2**

---

# 3. Marking Distribution

| Section | Topic | Maximum Marks |
|---|---|---:|
| A | Basic Formula Operations | 15 |
| B | IF, AND and OR | 20 |
| C | IFS and Advanced Classification | 15 |
| D | Conditional Aggregation | 25 |
| E | IFERROR and Integrated Formulas | 15 |
| F | Business Analysis | 10 |
| **TOTAL** | **Week 3 Final Assessment** | **100** |

## 4. Assessment Evaluation Criteria

Your workbook will be evaluated on:

- Formula accuracy.
- Correct logical conditions.
- Appropriate function selection.
- Correct cell references.
- Correct calculated results.
- Data consistency.
- Business interpretation.
- Worksheet organisation and formatting.

## 5. Final Submission Checklist

- [ ] All six sections completed.
- [ ] All datasets entered correctly.
- [ ] Formulas applied to every applicable record.
- [ ] No unintended calculation errors.
- [ ] Financial values formatted as currency.
- [ ] Percentages formatted correctly.
- [ ] Summary KPIs verified.
- [ ] Business interpretations supported by calculated results.
- [ ] Workbook saved with the required filename.

---

# 6. Final Assessment Record

| Section | Marks Obtained | Maximum Marks |
|---|---:|---:|
| A — Basic Formula Operations | 12 | 15 |
| B — IF, AND and OR | 18 | 20 |
| C — IFS and Classification | 15 | 15 |
| D — Conditional Aggregation | 20 | 25 |
| E — IFERROR and Integrated Formulas | 15 | 15 |
| F — Business Analysis | 8 | 10 |
| **FINAL SCORE** | **85** | **100** |

**Final Percentage: 85%**

**Assessment Status: Completed**

---

## 7. Skills Developed During Week 3

By completing this assessment, you have practised:

1. Arithmetic and comparison operators.
2. Formula construction and operator precedence.
3. Relative, absolute and mixed cell references.
4. IF and nested logical decisions.
5. AND and OR combinations.
6. IFS-based classification.
7. SUMIF and SUMIFS.
8. COUNTIF and clsCOUNTIFS.
9. AVERAGEIF and AVERAGEIFS.
10. Criteria syntax and conditional calculations.
11. IFERROR and calculation error handling.
12. Integrated formulas for business decisions.
13. Financial calculations and performance analysis.

**End of Week 3 — Final Practical Assessment**