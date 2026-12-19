# SQL Learning Journey

## 1. SELECT and DISTINCT

### 1. What is the SELECT Statement?

The SELECT statement is used to retrieve or fetch data from a table in a database.

It allows us to display specific columns or all the columns from a table.

In simple words, SELECT helps us see the data stored inside a table.

**Syntax:**

```sql
SELECT column_name
FROM table_name;
```

**Example:**

```sql
SELECT name
FROM student1;
```

This query displays only the `name` column from the student1 table.

---

### 2. Selecting Multiple Columns

We can also retrieve more than one column from a table by separating the column names using commas.

**Syntax:**

```sql
SELECT column1, column2
FROM table_name;
```

**Example:**

```sql
SELECT name, city
FROM student1;
```

This query displays only the name and city of all students.

Other columns such as rollno, marks and grade will not be displayed.

---

### 3. Selecting All Columns

To retrieve all the columns from a table, we use the asterisk (`*`) symbol.

The asterisk represents all columns in the table.

**Syntax:**

```sql
SELECT *
FROM table_name;
```

**Example:**

```sql
SELECT *
FROM student1;
```

This query displays all the columns and records present in the student1 table.

**Important:**

- `*` represents all columns.
- We don't need to write every column name separately.
- It is useful when we want to view the complete table.

---

### 4. What is DISTINCT?

The DISTINCT keyword is used to retrieve only unique values from a column or combination of columns.

It removes duplicate values from the result.

In simple words, DISTINCT helps us display each different value only once.

**Syntax:**

```sql
SELECT DISTINCT column_name
FROM table_name;
```

**Example:**

```sql
SELECT DISTINCT city
FROM student1;
```

Suppose the city column contains:

- Pune
- Mumbai
- Mumbai
- Delhi
- Delhi
- Delhi

The output will be:

| city   |
|---     |
| Pune   |
| Mumbai |
| Delhi  |

Here, Mumbai and Delhi appear only once, even though multiple students belong to these cities.

**Important:**

- DISTINCT removes duplicate values from the output.
- It does not delete duplicate records from the original table.
- The original table remains unchanged.

---

### 5. DISTINCT on Multiple Columns

DISTINCT can also be applied to multiple columns together.

In this case, SQL checks the combination of all the selected columns and removes duplicate combinations.

**Syntax:**

```sql
SELECT DISTINCT column1, column2
FROM table_name;
```

**Example:**

```sql
SELECT DISTINCT city, grade
FROM student1;
```

This query displays unique combinations of city and grade.

For example, if multiple students belong to Delhi and have grade A, the combination (Delhi, A) will appear only once.

However, (Delhi, B) will be treated as a different combination.

---

### 6. Difference Between SELECT and DISTINCT

| SELECT                                  | DISTINCT                                        |
|---                                      |---                                              |
| Retrieves data from a table.            | Retrieves only unique results.                  |
| Can display duplicate values.           | Removes duplicate combinations from the output. |
| Used to select specific or all columns. | Used with SELECT to eliminate duplicates.       |

---

### 7. Important Points to Remember

1. SELECT is used to retrieve data from a table.
2. We can select one column, multiple columns or all columns.
3. The `*` symbol represents all columns.
4. DISTINCT removes duplicate values from the query result.
5. DISTINCT does not modify or delete data from the original table.
6. DISTINCT can be applied to multiple columns.
7. DISTINCT works on the combination of selected columns when multiple columns are specified.

**Conclusion:**

SELECT and DISTINCT are fundamental SQL keywords used to retrieve data from a database. SELECT helps us fetch the required information, while DISTINCT ensures that duplicate results are not displayed.