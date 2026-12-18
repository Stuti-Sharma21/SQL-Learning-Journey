# SQL Learning Journey

## 4. Keys in DBMS and SQL

### 1. What are Keys?

A key is an attribute or a combination of attributes used to identify records in a table.

Keys help:
- Uniquely identify records.
- Avoid ambiguity between records.
- Establish relationships between tables.
- Maintain data integrity.

Example:

Consider a Students table:

| Student_ID | Name  | Email           |
|---         |---    |---              |
| 101        | Stuti | stuti@gmail.com |
| 102        | Riya  | riya@gmail.com  |
| 103        | Aarav | aarav@gmail.com |

Here, `Student_ID` can uniquely identify each student.

--- -----------------------------------------------------------------------------------------------------------

## 2. Types of Keys

### 1. Super Key

A Super Key is an attribute or a combination of attributes that can uniquely identify each record in a table.

It may contain additional attributes that are not necessary for unique identification.

**Example:**

Consider a Students table with the following attributes:

- Student_ID
- Email
- Name

Assume both Student_ID and Email are unique.

Possible Super Keys:

- Student_ID
- Email
- (Student_ID, Name)
- (Email, Name)
- (Student_ID, Email)

All these combinations can uniquely identify a student.

**Important:** A Super Key may contain unnecessary attributes.
-------------------------------------------------------------------------------------------------------------

### 2. Candidate Key

A Candidate Key is a minimal Super Key.

It uniquely identifies each record and does not contain any unnecessary attributes.

**Example:**

If both Student_ID and Email are unique:

- Student_ID
- Email

Both are Candidate Keys.

However, (Student_ID, Name) is not a Candidate Key because Student_ID alone is sufficient to identify the record.

**Important:** Every Candidate Key is a Super Key, but every Super Key is not necessarily a Candidate Key.

------------------------------------------------------------------------------------------------------------------

### 3. Primary Key (completed)

A Primary Key is the Candidate Key selected to uniquely identify each record in a table.

Features:
- Every value must be unique.
- It cannot contain NULL values.
- A table can have only one Primary Key.
- It can consist of one or multiple columns.

**Example:**

```sql
CREATE TABLE students (
    student_id INT PRIMARY KEY,
    name VARCHAR(50),
    age INT
);
```
or

```sql
CREATE TABLE students (
    student_id INT,
    name VARCHAR(50),
    age INT,
    PRIMARY KEY(Student_id);
);



Here, `student_id` is the Primary Key.

It uniquely identifies every student.

---------------------------------------------------------------------------------------------------------------

`### 4. Alternate Key`

An Alternate Key is a Candidate Key that is not selected as the Primary Key.

**Example:**

Suppose a Students table has:

- Student_ID
- Email
- Name

If both Student_ID and Email uniquely identify students and Student_ID is selected as the Primary Key, then Email becomes an Alternate Key.

**Important:** Alternate Keys are the remaining Candidate Keys that were not selected as the Primary Key.

-----------------------------------------------------------------------------------------------------------------

`### 5. Foreign Key (completed)`

A Foreign Key is an attribute or combination of attributes in one table that refers to a Candidate Key (commonly a Primary Key) in another table.

It establishes a relationship between two tables.

**Example:**

Departments Table:

| Department_ID | Department_Name |
|---            |---              |
| 1             | CSE             |
| 2             | ECE             |

Students Table:

| Student_ID | Name  | Department_ID |
|---         |---    |---            |
| 101        | Stuti | 1             |
| 102        | Riya  | 2             |

Here:
- `Department_ID` is the Primary Key in the Departments table.
- `Department_ID` in the Students table is a Foreign Key.
- It connects students with their respective departments.

A Foreign Key helps maintain referential integrity between tables.

---------------------------------------------------------------------------------------------------------------

`### 6. Composite Key`

A Composite Key is a key formed using two or more attributes together to uniquely identify a record.

Neither attribute may be sufficient individually, but their combination uniquely identifies the record.

**Example:**

Consider an Enrollments table:

| Student_ID | Course_ID | Semester |
|---         |---        |---       |
| 101        | 501       | 5        |
| 101        | 502       | 5        |
| 102        | 501       | 5        |
Here:
- Student_ID alone may repeat.
- Course_ID alone may repeat.
- The combination of Student_ID and Course_ID identifies each enrollment.

Therefore, (Student_ID, Course_ID) forms a Composite Key.

-----------------------------------------------------------------------------------------------------------------

`### 7. Unique Key`

A Unique Key is used to ensure that duplicate values are not stored in a particular column or combination of columns.

**Example:**

In a Students table, Email can be unique because two students should not have the same email address.

**Important:**
- A table can have multiple UNIQUE constraints.
- Unlike a Primary Key, a UNIQUE column can allow NULL values in MySQL.
- MySQL permits multiple NULL values in a UNIQUE column.

We will study its SQL implementation in the Constraints section.

----------------------------------------------------------------------------------------------------------------

`### 8. Natural Key`

A Natural Key is a key that has real-world meaning and already exists as an attribute of the data.

**Examples:**
- Email address
- Passport number
- Government-issued identification number

It is derived from actual information rather than being artificially generated for database identification.

-------------------------------------------------------------------------------------------------------------------

`### 9. Surrogate Key`

A Surrogate Key is an artificially generated key used to uniquely identify records.

It does not have any real-world meaning.

**Example:**

```sql
student_id INT AUTO_INCREMENT PRIMARY KEY
```

Here, MySQL automatically generates a new ID for every inserted student.

It is commonly used as a Primary Key.

-------------------------------------------------------------------------------------------------------------------

## 3. Important Differences

### Super Key vs Candidate Key

| Super Key                   | Candidate Key                      |
|-----------------------------|------------------------------------|
| Uniquely identifies records | Uniquely identifies records        |
| May contain extra attributes| Contains no unnecessary attributes |
| Does not have to be minimal | Must be minimal                    |

### Candidate Key vs Primary Key

| Candidate Key                                   | Primary Key                                   |
|-------------------------------------------------|-----------------------------------------------|
| All minimal keys capable of identifying records | One Candidate Key selected for identification |
| A table can have multiple Candidate Keys        | A table can have only one Primary Key         |
| May be selected or not selected                 | Always selected from Candidate Keys           |

### Primary Key vs Foreign Key

| Primary Key                              | Foreign Key                               |
|------------------------------------------|-------------------------------------------|
| Uniquely identifies records in its table | Establishes a relationship between tables |
| Cannot contain NULL                      | Can contain NULL unless restricted        |
| Only one Primary Key per table           | A table can have multiple Foreign Keys    |
| Values must be unique                    | Values can repeat                         |

---

## 4. Important Points to Remember

1. A key helps uniquely identify records in a database.
2. Every Candidate Key is a Super Key.
3. A Candidate Key is a minimal Super Key.
4. A Primary Key is selected from the Candidate Keys.
5. Alternate Keys are Candidate Keys not selected as the Primary Key.
6. A Foreign Key establishes relationships between tables.
7. A Composite Key consists of two or more attributes.
8. A Natural Key has real-world meaning.
9. A Surrogate Key is artificially generated.
10. A table can have only one Primary Key, but it can contain multiple Foreign Keys.

---

## 5. What I Learned

- Understanding the concept and purpose of keys.
- Difference between Super Keys and Candidate Keys.
- Understanding Primary Keys and Alternate Keys.
- Establishing relationships using Foreign Keys.
- Understanding Composite Keys.
- Difference between Natural and Surrogate Keys.
- Understanding the role of keys in database design.

---
keys not marked as completed will be overed later