# SQL for Data Analysts — Getting Started with PostgreSQL, Neon & pgAdmin 4

## Learning Module 01: Database Connection, Environment Setup & Database Exploration

**Database:** PostgreSQL 18.7  
**Cloud Provider:** Neon  
**Database Client:** pgAdmin 4  
**Learning Objective:** Move from knowing SQL syntax to using SQL in a professional Data Analyst workflow.

---

# 1. Introduction: From Learning SQL to Applying SQL

Knowing SQL syntax is different from using SQL as a Data Analyst.

When learning SQL, we usually practise commands such as:

- SELECT
- INSERT
- UPDATE
- DELETE
- CREATE TABLE
- JOIN
- GROUP BY

But in an actual company, an analyst doesn't simply open SQL and start writing queries.

An analyst first needs to understand:

1. Where is the data stored?
2. Which database contains the required information?
3. Which tables are available?
4. How are those tables connected?
5. What information can be collected?
6. How can the data be retrieved safely?
7. How can the collected data be prepared for analysis?

This is the foundation of working with SQL professionally.

### Industry workflow

Business Question → Database Identification → Connection → Database Exploration → Data Collection → Data Validation → Data Analysis → Reporting

**Example:**

Suppose an e-commerce company asks:

"Which products generated the highest revenue last month?"

Before answering, we need to identify:

- Customer information.
- Order information.
- Product information.
- Quantity sold.
- Selling price.

These details may be stored in different database tables.

Our job as analysts is to locate and collect the relevant information using SQL.

---

# 2. Understanding the Database Environment

Before connecting to a database, understand three important terms.

## 2.1 PostgreSQL

**Simple definition:** PostgreSQL is an open-source relational database management system (RDBMS).

It is software that stores, organizes, manages, and retrieves structured data.

### Why does it exist?

Businesses generate enormous amounts of information:

- Customer records.
- Sales transactions.
- Employee information.
- Financial records.
- Inventory details.
- Product information.

PostgreSQL helps store this information in an organized and reliable way.

### Real-world example

An e-commerce company may maintain:

| Customer_ID | Customer_Name | City |
|---|---|---|
| 101 | Rahul | Dhanbad |
| 102 | Priya | Ranchi |
| 103 | Amit | Bokaro |

PostgreSQL stores this information and allows authorized users to retrieve it using SQL.

## 2.2 pgAdmin 4

**Simple definition:** pgAdmin 4 is a graphical management tool for PostgreSQL.

It allows us to interact with PostgreSQL without depending entirely on the command line.

### What can we do with pgAdmin?

- Connect to PostgreSQL servers.
- Create and manage databases.
- Explore schemas and tables.
- Execute SQL queries.
- View query results.
- Manage database objects.
- Inspect constraints and relationships.

### Important distinction

PostgreSQL is the database management system.

pgAdmin is the interface through which we communicate with PostgreSQL.

Think of PostgreSQL as an engine and pgAdmin as the dashboard through which you operate it.

## 2.3 Neon

**Simple definition:** Neon is a managed cloud PostgreSQL service.

It provides hosted PostgreSQL databases that can be accessed remotely.

### Why does Neon exist?

Traditionally, you might install PostgreSQL on your own computer and run the database locally.

However, businesses often need databases that can be accessed by authorized applications and team members over the internet.

Neon provides a hosted PostgreSQL environment without requiring you to manage the underlying database server infrastructure yourself.

### PostgreSQL vs Neon vs pgAdmin

| Technology | Purpose |
|---|---|
| PostgreSQL | Database management system |
| Neon | Cloud-hosted PostgreSQL service |
| pgAdmin 4 | Graphical database management client |

**Remember:** Neon uses PostgreSQL. It does not replace SQL or PostgreSQL.

---

# 3. Understanding Database Architecture

A PostgreSQL environment follows a hierarchy.

**Server → Database → Schema → Database Objects → Records**

Let's understand each level.

## 3.1 Server

A server is the PostgreSQL service that accepts database connections and processes requests.

In our setup, the PostgreSQL server is hosted by Neon.

## 3.2 Database

A database is an organized collection of related database objects.

Our connected Neon database is:

`neondb`

A company might maintain separate databases for:

- Sales.
- Finance.
- Human Resources.
- Inventory.

## 3.3 Schema

A schema is a logical container inside a database.

It helps organize database objects.

For example:

`public.customers`

Here:

- `public` is the schema.
- `customers` is the table.

A database can contain multiple schemas.

## 3.4 Tables

Tables store structured information in rows and columns.

Example:

| Customer_ID | Customer_Name | City |
|---|---|---|
| 101 | Rahul | Dhanbad |
| 102 | Priya | Ranchi |
| 103 | Amit | Bokaro |

## 3.5 Rows and Columns

- Row: One individual record.
- Column: One particular attribute or field.

For example, in a customer table:

- Customer_ID identifies a customer.
- Customer_Name stores the customer's name.
- City stores the customer's location.

---

# 4. Connecting Neon with pgAdmin 4

Our objective was to connect a cloud-hosted PostgreSQL database to pgAdmin manually.

We did not integrate Neon with ChatGPT. The connection is directly between pgAdmin and Neon.

## 4.1 Obtain Neon connection details

First, open the Neon Console.

1. Open your Neon project.
2. Navigate to Branches.
3. Select the required branch.
4. Click Connect.
5. Select the database.
6. Select the database role.
7. Copy the PostgreSQL connection string.

A typical Neon connection string looks like this:

```text
postgresql://USERNAME:PASSWORD@HOSTNAME/DATABASE?sslmode=require
```

## 4.2 Understand the connection string

Each part provides information required to establish the connection.

| Component | Meaning |
|---|---|
| `postgresql://` | Database connection protocol |
| USERNAME | Database username |
| PASSWORD | Authentication password |
| HOSTNAME | Address of the PostgreSQL server |
| DATABASE | Database name |
| `sslmode=require` | Requires an encrypted SSL connection |

The default PostgreSQL port is:

`5432`

**Important:** Never share your full connection string or database password publicly. It contains authentication credentials.

## 4.3 Register the server in pgAdmin

Open pgAdmin 4.

Follow these steps:

1. Locate Servers in the Browser panel.
2. Right-click Servers.
3. Select Register.
4. Select Server.

A registration window will appear.

### General tab

Enter a meaningful connection name.

For our production connection:

`Neon_Analytics`

### Connection tab

Enter the details extracted from the Neon connection string.

| pgAdmin Field | Value |
|---|---|
| Host name/address | Neon hostname |
| Port | 5432 |
| Maintenance database | neondb |
| Username | neondb_owner |
| Password | Your Neon password |

You can enable Save Password if you are using your own trusted computer.

### SSL tab

Set:

`SSL Mode = Require`

Then click Save.

## 4.4 Verify the connection

After registration:

1. Expand Servers.
2. Expand Neon_Analytics.
3. Expand Databases.
4. Select neondb.
5. Right-click the database.
6. Open Query Tool.

Execute:

```sql
SELECT
    current_database() AS database_name,
    current_user AS connected_user,
    version() AS postgres_version;
```

### Our actual result

| Field | Result |
|---|---|
| Database | neondb |
| User | neondb_owner |
| PostgreSQL Version | 18.7 |
| Server Architecture | 64-bit ARM Linux |

The PostgreSQL version information also showed:

`aarch64-unknown-linux-gnu`

This tells us the database server is running in a Linux ARM64 environment.

It is not running directly on our Windows laptop.

### What does this confirm?

- pgAdmin successfully communicated with Neon.
- Authentication succeeded.
- PostgreSQL returned the database information.
- The connection is operational.

---

# 5. Understanding the Two Database Environments

Once the production connection was working, we established a separate development environment.

This is an important professional practice.

## 5.1 What is a production environment?

Production is the environment used for actual business operations.

It may contain real:

- Customer information.
- Sales transactions.
- Financial records.
- Inventory data.
- Business reports.

Mistakes in production can affect actual business operations.

Therefore, analysts should avoid experimenting directly in production.

## 5.2 What is a development environment?

Development is a separate environment used for:

- Learning.
- Experimentation.
- Testing SQL queries.
- Creating sample tables.
- Inserting sample records.
- Testing database relationships.
- Practising data transformations.

## 5.3 Why did we create a separate branch?

Neon supports database branching.

A branch provides a separate database environment based on another branch.

We created a new branch:

`analyst_training`

Its parent branch was:

`production`

We also disabled automatic deletion after seven days so the branch would remain available for our ongoing exercises.

### Our database environment structure

| Environment | Branch | Purpose |
|---|---|---|
| Production | production | Original database environment |
| Development | analyst_training | SQL learning and experimentation |

**Important:** A Neon branch is not the same as a PostgreSQL schema.

A branch is a separate database environment. A schema is an organizational container inside a database.

## 5.4 Connect the development branch separately

After creating the branch:

1. Open Neon Console.
2. Navigate to Branches.
3. Select analyst_training.
4. Click Connect.
5. Select the database and role.
6. Copy the new connection string.

Now return to pgAdmin.

1. Right-click Servers.
2. Select Register → Server.
3. Open the General tab.
4. Enter:

`Neon_Analytics_Dev`

5. In the Connection tab, enter the details from the development branch connection string.
6. Set SSL Mode to Require.
7. Click Save.

### Our pgAdmin structure

```text
Servers
│
├── Neon_Analytics
│   └── Production
│
└── Neon_Analytics_Dev
    └── Development
```

The server names are labels created in pgAdmin. They do not independently prove which Neon branch is connected.

To verify the branch, compare the selected branch in Neon Console with the connection endpoint used in pgAdmin.

**Our current progress:** Both `Neon_Analytics` and `Neon_Analytics_Dev` are visible in the pgAdmin Servers list.

The development connection has been registered. Its final branch identity check is the next verification step.

---

# 6. Professional Database Exploration

Before collecting data, a Data Analyst needs to understand the existing database structure.

This process is called:

**Database Exploration or Schema Discovery**

It means identifying the available database objects and understanding how information is organized.

Why is this important?

Imagine a company asks you to calculate monthly sales revenue.

You cannot write an accurate query without knowing:

- Where order information is stored.
- Where product information is stored.
- Which columns contain quantities.
- Which columns contain selling prices.
- How the tables are connected.

Therefore, exploration comes before data collection.

## 6.1 First exploration query: Identify the current database

```sql
SELECT
    current_database() AS database_name,
    current_user AS connected_user,
    current_schema() AS current_schema;
```

This tells us:

- Which database is currently selected.
- Which database role is being used.
- Which schema is currently active.

## 6.2 Second exploration query: Discover schemas

We executed:

```sql
SELECT
    schema_name
FROM information_schema.schemata
ORDER BY schema_name;
```

### What is information_schema?

`information_schema` is a standard collection of views that provides metadata about database objects.

Metadata means information about the database itself.

For example:

- Available schemas.
- Table names.
- Column names.
- Constraints.
- Data types.

We used it to identify the schemas available in our database.

### Our actual result

| Schema | Purpose |
|---|---|
| information_schema | Standard database metadata |
| pg_catalog | PostgreSQL internal system information |
| pg_toast | Internal storage for large values |
| public | Default schema for user-created objects |

### Understanding these schemas

**information_schema**

Provides standardized metadata about database objects.

**pg_catalog**

Contains PostgreSQL's internal system catalogs.

**pg_toast**

Handles internal storage for large field values that cannot conveniently fit in ordinary table storage.

**public**

A commonly used default schema for application tables and other objects.

For our training, `public` will be our primary working schema.

## 6.3 Third exploration query: Identify existing tables

We executed:

```sql
SELECT
    table_schema,
    table_name
FROM information_schema.tables
WHERE table_type = 'BASE TABLE'
  AND table_schema NOT IN (
      'pg_catalog',
      'information_schema'
  )
ORDER BY table_schema, table_name;
```

### Understanding the query

**SELECT**

Specifies the columns we want to retrieve.

**FROM information_schema.tables**

Reads metadata about available tables.

**WHERE table_type = 'BASE TABLE'**

Restricts the results to actual tables rather than views or other table-like objects.

**AND table_schema NOT IN (...)**

Excludes PostgreSQL's internal schemas and standard metadata schema.

**ORDER BY**

Sorts the output alphabetically.

### Result

Our query returned no user-created tables.

This means no ordinary user-created tables were found in the schemas included in our search.

## 6.4 Fourth exploration query: Identify tables and views

We also executed:

```sql
SELECT
    schemaname,
    tablename,
    'Table' AS object_type
FROM pg_tables
WHERE schemaname NOT IN (
    'pg_catalog',
    'information_schema'
)

UNION ALL

SELECT
    schemaname,
    viewname,
    'View' AS object_type
FROM pg_views
WHERE schemaname NOT IN (
    'pg_catalog',
    'information_schema'
)

ORDER BY schemaname, object_type;
```

### What does this query do?

It combines information from two PostgreSQL system views.

**pg_tables**

Provides information about tables.

**pg_views**

Provides information about views.

**UNION ALL**

Combines the results of both queries while retaining duplicate rows if any exist.

**'Table' AS object_type**

Adds a label identifying the object as a table.

**'View' AS object_type**

Adds a label identifying the object as a view.

### Our actual result

The query returned no user-created tables or views in the searched schemas.

### What did we learn?

Our database contains the standard PostgreSQL schemas, including `public`, but no user-created tables or views were found in our searches.

This is a useful starting point for building our own practice dataset.

---

# 7. Our Current Database Status

Here is what we have established so far.

| Component | Current Status |
|---|---|
| PostgreSQL | Connected |
| Neon Cloud Database | Connected |
| pgAdmin 4 | Configured |
| Production connection | Neon_Analytics |
| Development connection | Neon_Analytics_Dev |
| Database name | neondb |
| Database role | neondb_owner |
| PostgreSQL version | 18.7 |
| Development branch | analyst_training |
| Public schema | Available |
| User-created tables | None found |
| User-created views | None found |

The development branch connection has been registered, but we still need to confirm its branch endpoint before creating our practice tables.

---

# 8. Professional Practices for a Data Analyst

These practices are important even when working on small projects.

## 8.1 Never experiment directly in production

Use a development or testing environment for:

- Creating tables.
- Inserting sample records.
- Testing queries.
- Modifying database structures.

## 8.2 Use meaningful connection names

Avoid names such as:

- Server 1
- PostgreSQL New
- Database Test

Prefer:

- Neon_Analytics
- Neon_Analytics_Dev
- Local_PostgreSQL

Clear names reduce the risk of working in the wrong environment.

## 8.3 Follow the principle of least privilege

A database user should receive only the permissions required for their job.

For example:

An analyst who only needs to retrieve sales reports may not need permission to delete customer records.

A read-only database role is preferable for production analysis when possible.

## 8.4 Protect credentials

Never:

- Share database passwords publicly.
- Upload connection strings to public repositories.
- Store credentials directly in shared SQL scripts.
- Share screenshots containing passwords.

## 8.5 Organize SQL scripts

A professional analyst should maintain organized SQL files.

For example:

```text
SQL_Analyst_Training/
│
├── 01_Database_Exploration/
│   ├── connection_verification.sql
│   └── schema_discovery.sql
│
├── 02_Data_Collection/
│   └── select_queries.sql
│
├── 03_Data_Cleaning/
│
├── 04_Data_Analysis/
│
└── 05_Projects/
```

This makes it easier to revisit previous work and maintain a record of queries.

---

# 9. What Comes Next?

We have completed the initial database setup and basic exploration.

Our next module will be:

## Module 02 — Building a Business Dataset for SQL Analysis

We'll build a realistic e-commerce database.

### Planned tables

**1. customers**

| Column | Purpose |
|---|---|
| customer_id | Unique customer identifier |
| customer_name | Customer name |
| email | Customer email |
| city | Customer location |
| registration_date | Registration date |

**2. orders**

| Column | Purpose |
|---|---|
| order_id | Unique order identifier |
| customer_id | Customer who placed the order |
| order_date | Date of purchase |
| order_status | Order status |

**3. order_items**

| Column | Purpose |
|---|---|
| order_item_id | Unique order item identifier |
| order_id | Related order |
| product_id | Related product |
| quantity | Units purchased |
| unit_price | Price per unit |

We'll also create a products table to store product names and categories.

### Business questions we'll eventually answer

1. How many customers have registered?
2. Which cities generate the most orders?
3. What is the total revenue?
4. Which products generate the highest revenue?
5. Who are the most valuable customers?
6. How does monthly revenue change over time?
7. Which orders are cancelled or pending?

These questions will help us move from basic SQL retrieval to practical business analysis.

---

# 10. Quick Revision

| Concept | Remember |
|---|---|
| PostgreSQL | Database management system |
| Neon | Managed cloud PostgreSQL service |
| pgAdmin | Graphical database management client |
| Server | PostgreSQL service accepting connections |
| Database | Organized collection of database objects |
| Schema | Logical container inside a database |
| Table | Stores structured records |
| Row | Individual record |
| Column | Attribute or field |
| Metadata | Information about database objects |
| Schema Discovery | Identifying available database structures |
| Production | Environment for actual business operations |
| Development | Environment for testing and experimentation |
| Branch | Separate Neon database environment |

**Final takeaway:**

A Data Analyst doesn't begin by blindly writing SQL queries. The analyst first understands the database environment, establishes a safe connection, explores the available structures, and identifies where the required information lives.

That is the professional foundation we've established in this first module.