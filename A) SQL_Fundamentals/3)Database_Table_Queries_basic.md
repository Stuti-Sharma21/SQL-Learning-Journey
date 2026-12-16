# SQL Learning Journey

## 3. Database and Table Queries

## PART A: Database Queries

## NOTE: my sql is not case sensitive

### 1. CREATE DATABASE

The `CREATE DATABASE` command is used to create a new database in MySQL.


```sql
       CREATE DATABASE database_name;
```
Example: CREATE DATABASE college;

This creates a database named `college`.

----------------------------------------------------------------------------------------------------

### 2. SHOW DATABASES

The `SHOW DATABASES` command is used to display all databases available in the MySQL server.


```sql
       SHOW DATABASES;
```
----------------------------------------------------------------------------------------------------

### 3. USE DATABASE

The `USE` command is used to select a database in which we want to perform operations.


```sql
       USE database_name;
```

EXAMPLE: USE college;


After executing this command, all subsequent table operations will be performed inside the selected database unless another database is selected.

-----------------------------------------------------------------------------------------------------

### 4. CREATE DATABASE IF NOT EXISTS

This command creates a database only if it does not already exist.

It prevents errors when we try to create a database that is already present.


```sql
       CREATE DATABASE IF NOT EXISTS database_name;
```
EXAMPLE:- CREATE DATABASE IF NOT EXISTS college;

-----------------------------------------------------------------------------------------------------


### 5. DROP DATABASE

The `DROP DATABASE` command is used to permanently delete an entire database, including all its tables and data.

```sql
       DROP DATABASE database_name;
```

EXAMPLE: DROP DATABASE college;

**Important:** This operation permanently removes the database and its contents.


-------------------------------------------------------------------------------------------------------


### 6. DROP DATABASE IF EXISTS

This command deletes a database only if it exists.

It prevents an error when the specified database is not present.

```sql
        DROP DATABASE IF EXISTS database_name;
```

EXAMPLE: DROP DATABASE IF EXISTS college;

--------------------------------------------------------------------------------------------------------


## PART B: Table Queries

### 1. CREATE TABLE

The `CREATE TABLE` command is used to create a new table inside a database.

A table stores data in the form of rows and columns.


```sql
CREATE TABLE table_name (
    column1 datatype constraint,
    column2 datatype constraint,
    column3 datatype constraint
);
```

EXAMPLE:-
CREATE TABLE students (
    id INT,
    name VARCHAR(50),
    age INT,
    marks DECIMAL(5,2)
);


This creates a table named `students` containing four columns.

--------------------------------------------------------------------------------------------------------

### 2. SHOW TABLES

The `SHOW TABLES` command displays all tables present in the currently selected database.

**Syntax:**

```sql
SHOW TABLES;
```

--------------------------------------------------------------------------------------------------------

### 3. DESCRIBE / DESC

The `DESCRIBE` command is used to view the structure of a table.

It displays information such as column names, data types, NULL allowance, keys and default values.

`DESC` is the shorter form of `DESCRIBE`.

**Syntax:**

```sql
DESCRIBE table_name;
```

OR

```sql
DESC table_name;
```

EXAMPLE:- DESC students;

----------------------------------------------------------------------------------------------------------

### 4. INSERT INTO

The `INSERT INTO` command is used to add new records (rows) to an existing table.

**Syntax:**

```sql
INSERT INTO table_name
VALUES (value1, value2, value3);
```

**Example:**

```sql
INSERT INTO students
VALUES (1, 'Stuti', 20, 89.50);
```

We can also specify column names while inserting data.



```sql
INSERT INTO table_name (column1, column2) VALUES (value1, value2);
```


EXAMPLE:-
INSERT INTO students (id, name) VALUES (2, 'Aarav');

Columns that are omitted must allow NULL or have a default value.

------------------------------------------------------------------------------------------------------

### 5. SELECT

The `SELECT` command is used to retrieve data from a table.

**Syntax:**

```sql
SELECT column_name FROM table_name;
```

EXAMPLE:- SELECT name FROM students;


To retrieve multiple columns:

```sql
SELECT name, age FROM students;
```

To retrieve all columns:

```sql
SELECT * FROM students;
```

Here, `*` represents all columns in the table.

---------------------------------------------------------------------------------------------------------

### 6. ALTER TABLE

The `ALTER TABLE` command is used to modify the structure of an existing table.

**A. ADD COLUMN**

Used to add a new column to an existing table.

```sql
ALTER TABLE students ADD email VARCHAR(100);
```

**B. MODIFY COLUMN**

Used to change the datatype or definition of an existing column.

```sql
ALTER TABLE students MODIFY age TINYINT;
```

**C. RENAME COLUMN**

Used to change the name of an existing column.

```sql
ALTER TABLE students RENAME COLUMN name TO student_name;
```

--------------------------------------------------------------------------------------------------------

### 7. TRUNCATE TABLE

The `TRUNCATE TABLE` command removes all records from a table but keeps its structure intact.

**Syntax:**

```sql
TRUNCATE TABLE table_name;
```

**Example:**

```sql
TRUNCATE TABLE students;
```

After executing this command:

- All records are removed.
- The table structure remains unchanged.
- New records can still be inserted into the table.
- In MySQL, the AUTO_INCREMENT counter is generally reset.

---------------------------------------------------------------------------------------------------------

### 8. DROP TABLE

The `DROP TABLE` command permanently deletes an entire table, including its structure and records.

**Syntax:**

```sql
DROP TABLE table_name;
```

EXAMPLE:- DROP TABLE students;

-------------------------------------------------------------------------------------------------------------

### 9. DROP TABLE IF EXISTS

This command deletes a table only if it exists.

It prevents an error if the specified table is not present.

**Syntax:**

```sql
DROP TABLE IF EXISTS table_name;
```

**Example:**

```sql
DROP TABLE IF EXISTS students;
```

---

## 4. Important Differences

### DELETE vs TRUNCATE vs DROP

| Command  | Purpose                                           |
|---       |---                                                |
| DELETE   | Removes selected or all records from a table      |
| TRUNCATE | Removes all records but keeps the table structure |
| DROP     | Deletes the entire table, including its structure |

### CREATE vs ALTER

| Command | Purpose                                     |
|---      |---                                          |
| CREATE  | Creates a new database or table             |
| ALTER   | Modifies the structure of an existing table |

---

## 5. Important Points to Remember

1. `CREATE DATABASE` creates a new database.
2. `SHOW DATABASES` displays available databases.
3. `USE` selects a database.
4. `DROP DATABASE` deletes an entire database.
5. `CREATE TABLE` creates a new table.
6. `SHOW TABLES` displays tables in the selected database.
7. `DESC` displays the structure of a table.
8. `INSERT INTO` adds new records.
9. `SELECT` retrieves records.
10. `ALTER TABLE` modifies the table structure.
11. `TRUNCATE TABLE` removes all records but retains the structure.
12. `DROP TABLE` deletes the entire table.

---

## 6. What I Learned

- Creating, selecting and deleting databases.
- Understanding basic database commands.
- Creating tables with different columns and datatypes.
- Inserting records into tables.
- Retrieving data using SELECT.
- Viewing table structures using DESC.
- Modifying table structures using ALTER.
- Understanding the difference between DELETE, TRUNCATE and DROP.

## ps:- someof these commands arent mentioned in code it will be shown later on