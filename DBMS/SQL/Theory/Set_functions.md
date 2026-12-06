## **Set Operations**

### **1. What are set operations?**

**Simple definition**: Set operations allow us to combine or compare the results of two or more `SELECT` queries.

Suppose a company maintains two separate sales datasets:

**Dataset A — Online sales**

| Order ID | Customer |
|----------|----------|
| 101 | Rahul |
| 102 | Priya |
| 103 | Aman |

**Dataset B — Store sales**

| Order ID | Customer |
|----------|----------|
| 103 | Aman |
| 104 | Neha |
| 105 | Karan |

Suppose management wants one report containing orders from both online and physical stores.

We could retrieve the records separately, but SQL provides a cleaner approach: `UNION` or `UNION ALL`.

### **2. UNION**

`UNION` combines the results of multiple `SELECT` queries and removes duplicate rows. 

Syntax:
```SQL
SELECT column1, column2
FROM table1

UNION

SELECT column1, column2
FROM table2;
```
**Why does UNION remove duplicates?**

Because sometimes we want a consolidated list of unique records rather than a record of every occurence.

For example:
- A list of all unique customers.
- A list of all products sold across different branches.
- A consolidated list of employee IDs from multiple deparments.

One important details: SQL checks whether the **entire selected row** is duplicated, not just one column.

For example:

| Order ID | Customer |
|----------|----------|
| 103 | Aman |
| 103 | Neha |

These are not duplicates because the complete rows differ.

### **3. UNION ALL**

`UNION ALL` combines query results whiler preserving the duplicat rows.

Syntax:

```SQL
SELECT column1, column2
FROM table1

UNION ALL

SELECT column1, column2
FROM table2
```

#### **UNION vs UNION ALL**

![alt text](../Image/image18.png)

#### **Practical business example:**

Imagine a company has two branches reporting their daily sales.

- If management wants a list of unique transactions, duplicate removal might be appropriate.
- If management wants total transaction activity, every transaction occurrence must be retained.

### **4. Important rules of UNION and UNION ALL**

#### **Rule 1: Both queries must return the same number of columns.**

Valid:

```SQL
SELECT column1 , column2
FROM table1

UNION

SELECT column1, column2 
FROM table2
```

Invalid:

```SQL
SELECT column1, column2
FROM table1

UNION

SELECT column1
FROM table2
```

#### **Rule 2: Corresponding columns must have compatible data types.**

For example:
```SQL
SELECT customer_id
FROM customer

UNION

SELECT employee_id
FROM employee
```
This works when both columns have compatible types, such as `INTEGER`.

But combining an integere with an unrelated data type may cause a type-resolution error.

#### **Rule 3: Column names come from the first SELECT.**

```SQL
SELECT customer_id AS person_id
FROM customer

UNION

SELECT employee_id AS staff_id
FROM employee;
```
The resulting column is named `person_id`, not `staff_id`.

#### **Rule 4: Column position matters, not column names.**

Suppose:

```SQL
SELECT customer_id, first_name
FROM customer

UNION

SELECT employee_name, employee_id
FROM employee;
```
Even if the columns have meaningful names, SQL aligns them by position:
- First column with first column.
- Second column with second column.

It does not automatically match columns based on their names.

#### **Rule 5: ORDER BY normally belongs at the end**

```SQL
SELECT customer_id, first_name
FROM customer

UNION 

SELECT emp_id, emp_name
FROM employee

ORDER BY customer_id;
```
The  final `ORDER BY` sorts the combine result, not each individual query.

### **5. Let's connect this to our Chinook database**

Suppose we want a list of all customers and employees, with a common structure.

```SQL
SELECT
    first_name,
    last_name,
    'Customer' AS person_type
FROM customer

UNION ALL

SELECT
    first_name,
    last_name,
    'Employee' AS person_type
FROM employee;
```

What is happening?

1. The first query retrieves customers.
2. The second query retrieves employees.
3. Both queries return three columns.
4. The third column identifies the source of each record.
5. `UNION ALL` preserves every row, even if a customer and employee have identical names.

### **INTERSECT and EXCEPT**

Imagine a company has two customer lists:

- Dataset A: Customers who purchased in January.
- Dataset B: Cutomers who purchased in February.

Management wants to know:
1. Which customers purchased in both months?
2. Which customers purchased in January but not February?

These are exactly the kinds of problems `INTERSECT` and `EXCEPT` solve.

### **1. INTERSECT**

`INTERSECT` returns only the rows that appear in both query results.

Think of it as finding the common records between two datasets.

**Dataset A — January cutomers:**

| Customer ID | Name |
|-------------|------|
| 101 | Rahul |
| 102 | Priya |
| 103 | Aman | 
| 104 | Neha |

**Dataset B — February customers:**

| Customer ID | Name |
|-------------|------|
| 102 | Priya |
| 103 | Aman |
| 105 | Karan |
| 106 | Sneha |

**SQL:**

```SQL 
SELECT customer_id, Name
FROM january_customers

INTERSECT

SELECT customer_id, Name
FROM february_customers;
```

**Result:**

| Customer ID | Name |
|-------------|------|
| 102 | Priya |
| 103 | Aman |

Why?
- Priya exists in both datasets.
- Aman exists in both datasets.
- Rahul and Neha exist only in January.
- Karan and Sneha exist only in February.

Only the common rows survive.
![alt text](../Image/image19.png)

#### **Why does INTERSECT exist?**
Business often need to identify common records.

For example:
- Customers who purchased in two different months.
- Products appearing in two inventory reports.
- Employees present in both training and certification lists.
- Vendors appearing in two procurement systems.

**Importan:** `INTERSECT` removes duplicate complete rows in its result, just like `UNION`.

### **2. EXCEPT**

`EXCEPT` returns rows that appear in the first query but do not appear in the second query.

Think of it as finding what is missing from the second dataset when compared with the first.

**Example**

Using our provious datasets:

```SQL
SELECT customer_id, customer_name
FROM january_customers

EXCEPT

SELECT customer_id, customer_name
FROM february_customers;
```

Result:
| Customer ID | Name |
|-------------|------|
| 101 | Rahul |
| 104 | Neha |

These customers purchased in January but did not appear in February.

**What if we reverse the queries?**

```SQL
SELECT customer_id, customer_name
FROM february_customers

EXCEPT

SELECT customer_id, customer_name
FROM january_customers;
```

Result:

| Customer ID | Name |
| ------------|------| 
| 105 | Karan |
| 106 | Sneha |

Now we find customers who purchased in February but not January.

### **3. Comparing all four set operations**

| Operation | What it returns | Duplicate handling |
|-----------|-----------------|--------------------|
| `UNION` | Rows from either query | Removes duplicates |
| `UNION ALL` | Rows from either query | Preserves duplicates |
| `INTERSECT` | Rows common to both queries | Removes duplicates |
| `EXCEPT` | Rows in first query but not second | Removes duplicates |

The key distinction:

- `UNION` asks: What exists in either dataset?
- `INTERSECT` asks: What exists in both?
- `EXCEPT` asks: What exists in the first but not the second?

### **4. Important rules**

The same compatibility rules we learned for UNION apply here.

1. **Both relations contains the same number of columns.**
2. **Corresponding columns need compatible data type.**
3. **Columns position matters.**
4. **Duplicate rows are removed.**
5. **Except is directional.**
    - `A EXCEPT B` is not the same as `B EXCEPT A`.

### **5. Real-world application: Data reconciliation**

Let's consider a company migrating customer records from an old database
to a new database.

| Old database | New database |
|--------------|--------------|
| 101 Rahul | 101 Rahul |
| 102 Priya | 102 Priya |
| 103  Aman | 104 Neha |
| 104 Neha | 105 Karan |

The company wants to validate the migration.

We can use:

#### **Find records common to both:**

```SQL 
SELECT customer_id
FROM old_database

INTERSECT

SELECT customer_id
FROM new_database;
```

#### **Find records missing from the new database:**

```SQL
SELECT customer_id
FROM old_database

EXCEPT

SELECT customer_id 
FROM new_database;
```

#### **Find newly appearing IDs in the new database:**

```SQL
SELECT customer_id
FROM new_database

EXCEPT

SELECT customer_id
FROM old_database;
```

This is useful in data migration, audit procedures, database validation, and financial reconciliation.

One subtle poit: these queries compare the selected values. If you select only `customer_id`, they compare IDs—not whether the customer's name or address also matches. To compare those attributes, inlude them in the SELECT list.

### **6. Practical exercise using Chinook**

#### **Exercise A — Customer who have invoices
Find customers whose IDs appear in both the `customer` table and the `invoice` table.

```SQL
SELECT customer_id
FROM customer

INTERSECT

SELECT customer_id
FROM invoice;
```

#### **Exercise B — Customers who have never purchased.**

Find customer IDs that appear in `customer` but not in `invoice`.

```SQL
SELECT customer_id
FROM customer

EXCEPT

SELECT customer_id
FROM invoice;
```

#### **Exercise C — Employees and customers with common first names.**

```SQL
SELECT first_name
FROM customer

INTERSECT 

SELECT first_name
FROM employee;
```

This finds first names apearing in both tables. It does not prove that the same individual exists in both.

#### **Write SQL queries**

1. Write a query to retrieve all unique first names from both the `customer` and `employee` tables.

```SQL
SELECT first_name
FROM customer

UNION 

SELECT first_name
FROM employee;
```

2. Write a query to retrieve all first names from both tables while preserving duplicate occurrences.

```SQL
SELECT first_name
FROM customer

UNION ALL

SELECT first_name
FROM employee;
```

3. Find all first names that appear in both the `customer` and `employee` tables.

```SQL
SELECT first_name
FROM customer

INTERSECT

SELECT first_name
FROM employee;
```

4. Find customer IDs that exist in the `customer` table but do not appear in the `invoice` table.

```SQL
SELECT customer_id
FROM customer

EXCEPT

SELECT customer_id
FROM invoice;
```

5. Find customer IDs that appear in both the `customer` and `invoice` tables.

```SQL
SELECT customer_id
FROM customer

INTERSECT

SELECT customer_id
FROM invoice;
```

6. Find all employee IDs that do not match any customer IDs.
Assume both ID columns have compatible data types. 

```SQL
SELECT employee_id
FROM employee

EXCEPT

SELECT customer_id
FROM customer;
```

7. Combine customers and employees into one report with these columns:
    - `first_name`
    - `last_name`
    - `person_type`

Ther `person_type` should contain either `Customer` or `Employee`. Preserve all records.

```SQL
SELECT
    first_name,
    last_name,
    'Customer' AS person_type
FROM customer

UNION ALL

SELECT 
    first_name,
    last_name,
    'Employee' AS person_type
FROM employee;
```

8. Modify previous question so that duplicate complete rows are removed.

```SQL
SELECT
    first_name,
    last_name,
    'Customer' AS person_type
FROM customer

UNION

SELECT 
    first_name,
    last_name,
    'Employee' AS person_type
FROM employee;
```

### **Business and Analytical challenges**

The company maintains two separate datasets.

**January sales**

| Transaction ID | Customer ID | Amount |
|----------------|-------------|--------|
| T101 | 1 | 500 |
| T102 | 2 | 800 |
| T103 | 3 | 400 |
| T104 | 4 | 900 |
| T105 | 2 | 800 |

**February sales**

| Transaction ID | Customer ID | Amount |
|----------------|-------------|--------|
| T103 | 3 | 400 |
| T106 | 5 | 700 |
| T107 | 2 | 800 |
| T108 | 6 | 300 | 
| T108 | 6 | 300 | 

**Question**: The finance manager wants a consolidated transaction report containing every transaction occurrence from January and February.

```SQL
SELECT 
    Transaction_id,
    Customer_id,
    Amount
FROM January_sales

UNION ALL 

SELECT
    Transaction_id,
    Customer_id,
    Amount
FROM February_sales
```

**Question**: Find the transactions that appear in both January and February.

```SQL
SELECT 
    Transaction_id,
    Customer_id,
    Amount
FROM January_sales

INTERSECT

SELECT
    Transaction_id,
    Customer_id,
    Amount
FROM February_sales;
```

**Question**: Find transactions that appear in January but not February.

```SQL
SELECT
    Transaction_id,
    Customer_id,
    Amount
FROM January_sales

EXCEPT

SELECT
    Transaction_id,
    Customer_id,
    Amount
FROM February_sales;
```

**Question**: Find customers who purchased in January but did not purchase in February.

```SQL
SELECT
    Customer_id
FROM January_sales

EXCEPT

SELECT 
    Customer_id
FROM February_sales;
```
I would compare the customer Id.

**Question**: The company wants to identify transaction IDs that appear in February but not January.

```SQL
SELECT
    Transaction_id
FROM February_sales

EXCEPT

SELECT
    Transaction_id
FROM January_sales;
```

#### **Analyst-level reasoning**

A manager says:
> "We migrated all January transactions into our new database. I want to confirm that no records were lost and no additional transaction IDs were introduced."

Explain how you would use `INTERSECT` and `EXCEPT` to validate the migration. 

Identify the two comparisons you would perform and what an empty result
would mean.

**Operation 1**

(new_data EXCEPT old_data) if the Result is empty "no additional transactions IDs were introduced. Else there are addtional IDs.

**Operation 2**

(old_data EXCEPT new_data) if the Result is empty "All of the old records has been successfully migrated to new database, else not.

### **Remember One Analytical Principle**

> **The columns we select determine what SQL considers equal.**

For example:

- Compare `customer_id` -> compare customer identities.
- Compare `first_name` -> compare first names.
- Compare `customer_id`, `first_name` -> compare complete ID-name combinations.