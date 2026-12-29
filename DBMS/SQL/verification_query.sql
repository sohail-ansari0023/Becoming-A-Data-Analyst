
-- Verification query.
SELECT
	current_database() AS database_name,
	current_user AS connected_user,
	version() AS postgres_version;

/* Explore the database like an Analyst
-----------------------------------------------------------------
Before collecting data, an analyst first discovers what data already
exists. 

This process is called database exploration or schema discovery.*/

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

/* What does this query do?
--------------------------------------------------------------
- information_schema.tables gives us information about tables
  in the database.

- table_schema tells us which schema contains each table.

- table_name tells us the table's name.

- The WHERE condition excludes PostgreSQL's system tables.

- ORDER BY organizes the output.

In simple terms, we're asking PostgreSQL:

"Show me all actual data tables available in this database."

----------------------------------------------------------------
Why is the result empty?
---------------------------------------------------------------

Think of a database as a company's filing room:
- Database = the entire filing room.
- Schema = a section or department.
- Table = a spreadsheet or register containing records.
- Row = an individual record.

Our neondb database exists, but it appears that no user-created
tables have been added yet.

-----------------------------------------------------------------
Let's investigate frther
---------------------------------------------------------------*/

-- Run this query to see which schemas exists:

SELECT
	schema_name
FROM information_schema.schemata
ORDER BY schema_name;

-- Next, run this query to check whether any veiws or other database
-- objects exist:

SELECT
    schemaname,
    tablename,
    'Table' AS object_type
FROM pg_tables
WHERE schemaname NOT IN ('pg_catalog', 'information_schema')

UNION ALL

SELECT
    schemaname,
    viewname,
    'View' AS object_type
FROM pg_views
WHERE schemaname NOT IN ('pg_catalog', 'information_schema')

ORDER BY schemaname, object_type;