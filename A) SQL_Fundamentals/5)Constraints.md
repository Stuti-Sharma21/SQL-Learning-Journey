# SQL Learning Journey

## 3. SQL Constraints

### 1. What are Constraints?

Constraints are rules applied to columns or tables in a database to control what type of data can be inserted, updated, or stored.

They help maintain **data accuracy, consistency, and integrity**.

In simple words, constraints prevent invalid data from entering a table.

**Example:**

- A student's age should not be negative.
- Every student must have a unique student ID.
- A student's name cannot be empty (if required).

These rules can be implemented using SQL Constraints.

### 2. Types of Constraints

There are six important SQL constraints:

1. NOT NULL
2. UNIQUE
3. CHECK
4. DEFAULT
5. PRIMARY KEY
6. FOREIGN KEY

---

### 3. NOT NULL Constraint

The NOT NULL constraint ensures that a column cannot store NULL values.

In simple words, it makes a column compulsory.

**Syntax:**

```sql
CREATE TABLE students (
    student_id INT,
    name VARCHAR(50) NOT NULL
);
```

**Example:**

```sql
CREATE TABLE students (
    student_id INT,
    name VARCHAR(50) NOT NULL,
    age INT
);
```

Here:
- `name` cannot be NULL.
- `age` can be NULL because NOT NULL is not applied to it.

**Important:** NULL means a missing or unknown value. It is different from 0 or an empty string.

---

### 4. UNIQUE Constraint

The UNIQUE constraint ensures that all values in a column are different.

It does not allow duplicate values.

**Syntax:**

```sql
CREATE TABLE students (
    student_id INT,
    email VARCHAR(100) UNIQUE
);
```

**Example:**

```sql
CREATE TABLE students (
    student_id INT,
    email VARCHAR(100) UNIQUE
);
```

Here:
- Every student must have a different email address.
- Two students cannot have the same email address.

**Example of invalid data:**

```sql
INSERT INTO students
VALUES (1, 'abc@gmail.com');

INSERT INTO students
VALUES (2, 'abc@gmail.com');
```

The second INSERT will fail because the email already exists.

**Important:** UNIQUE and PRIMARY KEY are different. A table can have multiple UNIQUE constraints, but only one PRIMARY KEY constraint.

---

### 5. CHECK Constraint

The CHECK constraint ensures that values inserted into a column satisfy a particular condition.

In simple words, it checks whether the data follows a given rule.

**Syntax:**

```sql
column_name datatype CHECK (condition)
```
or 
```sql
column_name datatype,
constraint constraint_name check(age>18)
```

**Example:**

```sql
CREATE TABLE students (
    student_id INT,
    name VARCHAR(50),
    age INT CHECK (age >= 18)
);
```
or 
```sql
CREATE TABLE students (
    student_id INT,
    name VARCHAR(50),
    age INT,
    city VARCHAR(50),
    CONSTRAINT chk_students_age_city CHECK (age >= 18 AND city = 'Solan')
);
```  


Here:
- Age must be greater than or equal to 18.
- Values below 18 will violate the CHECK constraint.

**Example of valid data:**

```sql
INSERT INTO students
VALUES (1, 'Stuti', 20);
```

**Example of invalid data:**

```sql
INSERT INTO students
VALUES (2, 'Rahul', 15);
```

The second INSERT will fail because age is less than 18.

Other examples of CHECK:

```sql
salary INT CHECK (salary > 0)

marks INT CHECK (marks BETWEEN 0 AND 100)
```

---

### 6. DEFAULT Constraint

The DEFAULT constraint automatically assigns a predefined value to a column when no value is provided for that column during insertion.

In simple words, if we don't provide a value, SQL uses the default value.

**Syntax:**

```sql
column_name datatype DEFAULT value
```

**Example:**

```sql
CREATE TABLE students (
    student_id INT,
    name VARCHAR(50),
    city VARCHAR(30) DEFAULT 'Chandigarh'
);
```

**Inserting data:**

```sql
INSERT INTO students
(student_id, name)
VALUES (1, 'Stuti');
```

Here, we did not provide a city.

SQL automatically assigns:

`Chandigarh`

**Important:** If we explicitly insert NULL, DEFAULT generally does not replace it. DEFAULT is used when the column is omitted or the DEFAULT keyword is specified.

---

### 7. PRIMARY KEY Constraint

The PRIMARY KEY constraint uniquely identifies every record in a table.

It combines two properties:

- UNIQUE: Duplicate values are not allowed.
- NOT NULL: NULL values are not allowed.

**Syntax:**

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50)
);
```

Here, `student_id` is the Primary Key.

It uniquely identifies every student.

**Important Points:**

- A table can have only one PRIMARY KEY constraint.
- It cannot contain duplicate values.
- It cannot contain NULL values.

---

### 8. FOREIGN KEY Constraint

The FOREIGN KEY constraint is used to establish a relationship between two tables.

It refers to the PRIMARY KEY (or another eligible UNIQUE key) of another table.

In simple words, it connects two tables.

**Example:**

First, create the department table:

```sql
CREATE TABLE department (
    dept_id INT PRIMARY KEY,
    dept_name VARCHAR(50)
);
```

Now, create the students table:

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    dept_id INT,
    FOREIGN KEY (dept_id)
    REFERENCES department(dept_id)
);
```

Here:

- `dept_id` in the department table is the PRIMARY KEY.
- `dept_id` in the students table is the FOREIGN KEY.
- The FOREIGN KEY connects students with their respective departments.

**Important:** A FOREIGN KEY value must match an existing referenced key value, unless it is NULL and NULL is permitted.

---

### 9. Difference Between Constraints

| Constraint  | Purpose                     |
|---          |---                          |
| NOT NULL    | Prevents NULL values        |
| UNIQUE      | Prevents duplicate values   |
| CHECK       | Checks a condition          |
| DEFAULT     | Provides a default value    |
| PRIMARY KEY | Uniquely identifies records |
| FOREIGN KEY | Connects two tables         |

---

### 10. Why Do We Use Constraints?

Constraints are important because they:

1. Maintain data accuracy.
2. Prevent invalid data.
3. Avoid duplicate records where uniqueness is required.
4. Maintain relationships between tables.
5. Improve data integrity and consistency.

**Conclusion:**

SQL Constraints are rules applied to database columns or tables to ensure that only valid and meaningful data is stored in a database.