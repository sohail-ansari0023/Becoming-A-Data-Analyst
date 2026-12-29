## **Data Definition and Constraints**

This is an important stage in PostgreSQL because we'll move beyond retrieving and manipulating data to nderstanding how databases are **created, structured, portected, and maintained safely**.

Think of it this way:
- DML (Data Manipulation Language) works with the data inside tables.
- DDL (Data Definition Language) creates and modifies the database structure.
- Constraints enforces rules that keep the data reliable.
- Transactions help ensure that database changes happen safely.

## **CREATE, ALTER, and DROP**

### **1. Understanding DDL**

DDL stands for Data Difinition Language. It is a category of SQL commands used to define and modify database structure.

#### **The three commands we'll study**

| Command | Purpose | Example |
|---------|---------|---------|
| CREATE | Creates a database object | Create a table |
| ALTER | Modifies an existing object | Add a column |
| DROP | Deletes an object | Delete a table |

Let's understand each one individually. 

### **2. CREATE**

`CREATE` is used to create database objects such as databases, tables, views, and indexes. 

For now, let's focus on tables.

Suppose we want to create a table to store customer information.

```SQL
CREATE TABLE customers (
    customer_id INTEGER,
    first_name VARCHAR(20),
    last_name VARCHAR(20),
    email VARCHAR(50),
    age INTEGER
);
```
The resulting structure:

| customer_id | first_name | last_name | email | age |
|=============|------------|-----------|-------|-----|
| INTEGER | VARCHAR(20) | VARCHAR(20) | VARCHAR(50) | INTEGER |

Notice that we have created the structure, not inserted any customer records.

### **3. ALTER**

`ALTER` modifies the structure of an existing database object.

Why is this necessary?

Suppose our company initially collected only customer names and emails. Later, management decides that every customer should also have a phone number.

We don't need to  delete the existing table and create a new one.

We can simply modify its structure.

#### **A. Adding a column**
```SQL
ALTER TABLE customers
ADD COLUMN phone_number VARCHAR(15);
```
Now the table has an additional column.

#### **B. Changing column's data type**
Suppose we want to change the `age` column from INTEGER to SMALLINT.

```SQL
ALTER TABLE customers
ALTER COLUMN age TYPE SMALLINT;
```

PostgreSQL attempts to convert the existing values to the new type. The conversion must be possible.

#### **C. Renaming a column**
Suppose we want to rename phone_number column to mobile_number.

```SQL
ALTER TABLE customers
RENAME COLUMN phone_number TO mobile_number;
```

#### **D. Removing a column**

```SQL
ALTER TABLE customers
DROP COLUMN mobile_number;
```

### **4. DROP**

`DROP` permanently removes a database object.

For example:

```SQL
DROP TABLE customers;
```
This removes the entire `customers` table, including its stored records and structure.

Compare:
```SQL
ALTER TABLE customers
DROP COLUMN age;
```
This removes only the `age` column.
```SQL
DROP TABLE customers;
```
This removes the entire table.

#### **Important distinction: DROP vs DELETE vs TRUNCATE**

| Command | What it removes |
|---------|-----------------|
| DROP | Entire database object | 
| DELETE | Selected rows or all rows |
| TRUNCATE | All rows from a table |

We'll explore the difference in greater detail when discussing safe data changes.

**Practical Warning:** Be especially careful with `DROP`. It can destroy important database structures and their data. Always verify the target object before executing destructive commands.

### **5. Practical Exercise — Build a Customer Table**

Assume we're buliding a small customer-management database.

#### **Task 1 — CREATE**

Create a table named `Customer_Records` with these columns:

| Column | Data type |
|--------|-----------|
| customer_id | INTEGER |
| first_name | VARCHAR(50) |
| last_name | VARCHAR(50) | 
| email | VARCHAR(50) |
| age | INTEGER |

```SQL 
CREATE TABLE Customer_Records (
    customer_id INTEGER,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(50),
    age INTEGER
);
```

#### **Task 2 — ALTER**

1. Add a `phone_number` column with `VARCHAR(15)`.
2. Change `age` from INTEGER to SMALLINT.
3. Rename `phone_number` to `mobile_number`.

```SQL
-- 1
ALTER TABLE Customer_Records
ADD COLUMN phone_number VARCHAR(15);

-- 2
ALTER TABLE Customer_Records
ALTER COLUMN age TYPE SMALLINT;

-- 3
ALTER TABLE Customer_Records
RENAME COLUMN phone_number to mobile_number;
```

#### **Task 3 — DROP**

Write a SQL statement to remove only the `mobile_number` column.

```SQL
ALTER TABLE Customer_Records
DROP COLUMN mobile_number;
```

## **Constraints: CHECK, UNIQUE, NOT NULL & DEFAULT**

### **1. Understanding Database Constraints**

A database constraints is a rule imposed on a table or column to control what kind of data can be inserted of updated.

Before accepting any record, PostgresSQL checks whether that record follows the defined rules.

#### **Why do constraints exist?**

Imagine we're managing a company's employee database.

Our employee table contains:

| Employee_ID | Name | Age | Salary | Email |
|---|---|---:|---:|---|
| 101 | Rahul | 25 | 35000 | rahul@gmail.com |
| 102 | Priya | -5 | 45000 | priya@gmail.com |
| 103 | Amit | 28 | -10000 | amit@gmail.com |
| 104 | NULL | 30 | 40000 | amit@gmail.com |

Look carefully.

There are several problems.

1. Rahul's record is valid.
2. Priya has negative age.
3. Amit has negative Salary.
4. Another employee has no name.
5. Amit's email adress is duplicated.

These are examples of poor data quality.

Without constraints, our database could accept records that make business analysis unreliable.

**Constraints prevent invalid data from entering our database in the first place.**

| Constraint | Purpose |
|-------------|---------|
| `NOT NULL` | ensures that a column cannot contain a NULL value. |
| `UNIQUE` | ensures that values in a column (or combination of columns) are not duplicated. |

**Important concept: UNIQUE vs NOT NULL**

These two constraints solve different problems.

| Constraint | Purpose |
|------------|---------|
| UNIQUE | Prevents duplicate values | 
| NOT NULL | Prevents missing NULL values | 
| CHECK | ensure that inserted or updated values satisfy a specified condition. | 
| DEFAULT | automatically assigns a predefined value when an INSERT statement doesn't provide a value for that column. |

we can combine them:

```SQL
Email VARCHAR(100) UNIQUE NOT NULL
```

This means:
- Email cannot be NULL.
- Email cannot be duplicated.

**PostgreSQL Note:** A `UNIQUE` constraint normally allows multiple NULL values because NULL values are not treated as equal. If we need to prohibit NULL, combine UNIQUE with NOT NULL.

### **2. Practical Exercise**

We'll build a small business database.

**Scenario: Employee Management System**

A company wants to create an employee table with the following requirements:

| Column | Data Type | Business Rule |
|--------|-----------|---------------|
| Employee_ID | INT | Unique | 
| Employee_Name | VARCHAR(100) | Cannot be NULL |
| Email | VARCHAR(150) | Unique and NOT NULL |
| Age | INT | Must be between 18 and 60 |
| Salary | NUMERIC(10,2) | Must be greater than 0 |
| Department | VARCHAR(50) | Default = 'General' |

#### **Task 1: Create the table**

Write a complete CREATE TABLE statement using the appropriate constraints.

```SQL
CREATE TABLE employee (
    Employee_ID INT UNIQUE,
    Employee_Name VARCHAR(100) NOT NULL,
    Email VARCHAR(150) UNIQUE NOT NULL,
    Age INT CHECK(Age >= 18 AND Age <= 60),
    Salary NUMERIC(10, 2) CHECK(Salary > 0),
    Department VARCHAR(50) DEFAULT('General')
);
```

#### **Task 2: Insert valid records**

Insert these two employees:

| ID | Name | Email | Age | Salary | Department |
|---|---|---|---:|---:|---|
| 101 | Rahul | rahul@gmail.com | 25 | 35000 | Finance |
| 102 | Priya | priya@gmail.com | 28 | 45000 | HR |

```SQL
INSERT INTO employee(Employee_ID, Employee_Name, Email, Age, Salary, Department)
VALUES
(101,'Rahul','rahul@gmail.com',25,35000,'Finance')
(102,'Priya','priya@gmailcom',28,45000,'HR')
```

## **Foreign Keys & Refrential Integrity (PostgresSQL)**

### **1. Understanding Foreign Keys**

A Foreign Key is a column(or combination of columns) That establishes relationships between two tables, it refrences the primary key or UNIQUE key in another table.

### **2. Understanding Referential Integrity**

Referential Integrity ensures that the relationships between tables remain consistent and valid.

>**A foreign key must reference an existing value in the referenced table, unless the foreign key value is NULL and NULL is permitted.**

#### **Why does it exist?**

Imagine an e-commerce database.

We have:

**Customers**
| Customer_ID | Customer_Name |
|---|---|
| 1 | Rahul |
| 2 | Priya |
| 3 | Amit |

**Orders**
| Order_ID | Customer_ID | Amount |
|---|---|---:|
| 101 | 1 | 5000 |
| 102 | 2 | 3000 |
| 103 | 5 | 7000 |

Order 103 belongs to Customer_ID 5.

But Customer 5 doesn't exist!

This creates an orphan record.

>**An orphan records are those records that refrences a parent that doesn't exist.**

Referential Integrity prevents this problem.

### **3. Creating a Foreign Key in PostgreSQL**

#### **Step 1: Create the Parent Table**

```SQL
CREATE TABLE Department(
    Dept_ID INT PRIMARY KEY,
    Dept_Name VARCHAR(30) NOT NULL
)
```

Why is this called the Parent Table?

Because other tables will reference its primary key.

#### **Step 2: Create the Child Table**

```SQL
CREATE TABLE Employee(
    Emp_ID INT PRIMARY KEY,
    Emp_Name VARCHAR(50) NOT NULL,
    Salary NUMERIC(10,2) CHECK(Salary > 0),
    Dept_ID INT,

    CONSTRAINT fk_department
    FOREIGN KEY (Dept_ID)
    REFERENCES Department(Dept_ID)
);
```
Let's understand this part:
```SQL
CONSTRAINT fk_department
FOREIGN KEY (Dept_ID)
REFERENCES Department(Dept_ID)
```
| SQL Component | Meaning |
|---|---|
| CONSTRAINT fk_department | Gives the constraint a name |
| FOREIGN KEY (Dept_ID) | Identifies the referencing column |
| REFERENCES Department | Identifies the parent table |
| (Dept_ID) | Identifies the referenced column |

**Important:** The referenced column must be a PRIMARY KEY or have a UNITQUE constraint.

#### **Real-world applications**

| Business System | Parent Table | Child Table |
|-----------------|--------------|-------------|
| E-commerce | Customers | Orders |
| Banking | Customers | Bank_Accounts |
| Education | Departments | Students |
| HR Management | Departments | Employee |
| Invetory | Suppliers | Products |

Foreign keys are fundamental to relational database design.

### **4. Adding a Foreign Key Using ALTER TABLE**

We don't always need to declare Foreign Keys while creating a table.

We can add them later.

```SQL
ALTER TABLE Employees
ADD CONSTRAINT fk_department
FOREIGN KEY (Dept_ID)
REFERENCES Department(Dept_ID);
```

This adds a Foreign Key constraint to an existing table.

**Important:** If existing records contain Dept_ID values that don't exist in Department, PostgreSQL will reject the constraint addition.

We must clean up or correct those records first.

### **5. Foreign Key vs Primary Key**

This distinction is extremely important for exams and interviews.

| Primary Key | Foreign Key |
|-------------|-------------|
| Uniquely identifies records | Establishes a relationship |
| Cannot be NULL | Can be NULL unless NOT NULL is specified |
| Must be UNIQUE | Can contains duplicates |
| Only one PRIMARY KEY constraint per table | Multiple Foreign Key can exist | 
| Identifies records in its own table | References a key in another table |

## **ON DELETE & ON UPDATE (PostgreSQL)**

Understand how parent-table changes affect records in child tables and how to control that behaviour using Foreign Key actions.

### **1. Understanding the problem**

Let's revisit our College Management System.

We have two tables.

**Department(Parent Table)**
| Dept_ID | Dept_Name |
|---------|-----------|
| 101 | commerce | 
| 102 | Computer Science |
| 103 | Management | 

**Student(Child Table)**
| Student_ID | Student_Name | Dept_ID |
|------------|--------------|---------|
| 1 | Rahul | 101 |
| 2 | Priya | 102 |
| 3 | Amit | 101 | 
| 4 | Neha | 103 |

Now imagine the college decides to remove the Commerce department.

What happens to Rahul and Amit?

They both reference Department 101.

We have a problem: deleting the department could leave students referencing a department that no longer exists.

This is where `ON DELETE` comes into play.

**Simple definition**

`ON DELETE` specifies what PostgreSQL should do with refrencing rows in child table when a refernced row in the parent table is deleted.

Similarly, `ON UPDATE` specifies what should happen when the referenced key in the parent table is updated.

### **2. Understanding ON DELETE Actions**

PostgreSQL supports five important referential actions.

1. CASCADE
2. SET NULL
3. SET DEFAULT
4. RESTRICT
5. NO ACTION

#### **A. ON DELETE CASCADE**

>**When a parent record is deleted, PostgreSQL automatically deletes all child records referencing that parent.**

```SQL
CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50) NOT NULL,
    Dept_ID INT,

    CONSTRAINT fk_department
    FOREIGN KEY (Dept_ID)
    REFERENCES Department(Dept_ID)
    ON DELETE CASCADE
);
```

**Real-world application**

Consider an e-commerce system.

A customer account is permanently deleted, and the business also wants to delete that customer's saved shopping-cart records.

CASCADE can be appropriate for dependent data such as temporary cart items.

**Important:** CASCADE is powerful, but dangerous if used carelessly. Deleting one parent record can remove many child records.

#### **B. ON DELETE SET NULL**

>**When a parent record is deleted, PostgreSQL set the corresponding referenced column values in child records to NULL.**

```SQL
CREATE TABLE Student (
    Student_ID INT PRIMARY KEY,
    Student_Name VARCHAR(50) NOT NULL,
    Dept_ID INT,

    CONSTRAINT fk_department
    FOREIGN KEY (Dept_ID)
    REFERENCES Department(Dept_ID)
    ON DELETE SET NULL
);
```
**Important condition**

The Foreign Key column must permit NULL.

This would create a problem:

```SQL
Dept_ID INT NOT NULL
```
Because PostgreSQL cannot set the value to NULL if the column prohibits NULL values.

**Real-world application:** An employee record might need to survive the deletion of an optional manager record, with the manager reference becoming NULL.

#### **C. ON DELETE SET DEFAULT**

>**When a parent record is deleted, PostgreSQL assigns the default valut to the corresponding Foreign key column in the child table.**

**Example**

Imagine a company has a default department for unassigned employees.

Department table:

| Dept_ID | Dept_Name |
|---------|-----------|
| 0 | General |
| 101 | Finance |
| 102 | HR |

Employee table:

| Emp_ID | Employee_Name | Dept_ID |
|--------|---------------|---------|
| 1 | Rahul | 101 | 
| 2 | Priya | 102 |

Suppose finance is deleted.

We want Rahul's department to become General (Dept_ID 0).

```SQL
CREATE TABLE Employee(
    Emp_ID INT PRIMARY KEY,
    Employee_Name VARCHAR(100) NOT NULL,
    Dept_ID INT DEFAULT 0,

    CONSTRAINT fk_department
    FOREIGN KEY (Dept_ID)
    REFERENCES Department(Dept_ID)
    ON DELETE SET DEFAULT
);
```
**Important condition**

The default value must satisfy the Foreign Key constraint.

That means Department 0 must already exist when the deletion takes place.

Otherwise, PostgreSQL will reject the deletion.

#### **D. ON DELETE RESTRICT**

>**RESTRICT prevents deletion of a parent record if child records reference it.**

**Example**

Department 101 has Rahul and Amit.

We execute:

```SQL
DELETE FROM Department
WHERE Dept_ID = 101;
```

PostgreSQL rejects the deletion.

Why?

Because students still reference Department 101.

We must first remove or reassign those student records.

#### **E. ON DELETE NO ACTION**

>**NO ACTION prevents a parent record deletion if it would violate referential integrity when the constraint is checked.**