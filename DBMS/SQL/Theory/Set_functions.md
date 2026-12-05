## **Set Operations**

### **1. What are set operations?**

**Simple definition**: Set operations allow us to combine or compare the results of two or more `SELECT` queries.

Suppose a company maintains two separate sales datasets:

**Dataset A — Online sales**

| Order ID | Customer |
|==========|----------|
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