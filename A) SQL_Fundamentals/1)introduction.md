# SQL Learning Journey

## 1. Introduction to SQL

### What is SQL?

SQL stands for Structured Query Language.

It is a standard language used to communicate with relational databases. It allows us to store, retrieve, manipulate and manage data.

### What is a Database?

A database is an organised collection of data that can be easily accessed, managed and updated.

Example: A college database may contain:
- Student information
- Faculty information
- Attendance records
- Marks and grades

### What is DBMS?

DBMS stands for Database Management System.

It is software that allows users to create, manage and interact with databases.

Examples:
- MySQL
- PostgreSQL
- Oracle Database
- Microsoft SQL Server

### What is RDBMS?

RDBMS stands for Relational Database Management System.

It stores data in tables consisting of rows and columns. Different tables can be related to each other using keys.

Example: A Students table and a Departments table can be connected using a department ID.

### What is MySQL?

MySQL is an open-source relational database management system that uses SQL to manage data.

SQL is the language, whereas MySQL is the database management system.

---

## 2. Basic Database Terminology

| Term | Meaning |
|---|---|
| Database | Collection of organised data |
| Table | Data organised into rows and columns |
| Row | A single record in a table |
| Column | An attribute or field |
| Schema | Structure or logical organisation of a database |
| Primary Key | Uniquely identifies each record |
| Foreign Key | Establishes a relationship between tables |

Example:

A Students table:

| Student_ID | Name | Age |
|---         |---   |---  |
| 101        | Aanya| 20  |
| 102        | Riya | 21  |
| 103        | Neha | 19  |

Here:
- Each row represents one student.
- Student_ID, Name and Age are columns.
- Student_ID can be used as a primary key.

---

## 3. Categories of SQL Commands

SQL commands are commonly divided into five categories.

### 1. DDL – Data Definition Language

Used to define or modify the structure of database objects.

Commands:
- CREATE
- ALTER
- DROP
- TRUNCATE

### 2. DML – Data Manipulation Language

Used to insert, modify and delete records in tables.

Commands:
- INSERT
- UPDATE
- DELETE

### 3. DQL – Data Query Language

Used to retrieve data from a database.

Command:
- SELECT

### 4. DCL – Data Control Language

Used to control database access and permissions.

Commands:
- GRANT
- REVOKE

### 5. TCL – Transaction Control Language

Used to manage transactions in a database.

Commands:
- COMMIT
- ROLLBACK
- SAVEPOINT

---

## 4. Important Points to Remember

1. SQL is used to communicate with relational databases.
2. MySQL is an RDBMS that uses SQL.
3. A table consists of rows and columns.
4. DDL deals with database structure.
5. DML deals with modifying records.
6. DQL retrieves records.
7. DCL manages permissions.
8. TCL manages transactions.

---

## 5. What I Learned

- Understanding databases and relational databases.
- Difference between SQL and MySQL.
- Basic database terminology.
- Five categories of SQL commands.