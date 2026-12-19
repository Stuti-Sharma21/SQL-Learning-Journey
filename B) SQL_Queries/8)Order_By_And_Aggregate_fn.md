# SQL Learning Journey

## 3. ORDER BY and Aggregate Functions

### 1. What is the ORDER BY Clause?

The ORDER BY clause is used to sort the records retrieved from a table based on one or more columns.

It arranges the output in ascending or descending order.

In simple words, ORDER BY helps us arrange data in the order we want.

**Syntax:**

```sql
SELECT column_name
FROM table_name
ORDER BY column_name ASC|DESC;
```

Here:
- ASC means ascending order.
- DESC means descending order.

**Example:**

```sql
SELECT * FROM student1
ORDER BY marks ASC;
```

This query displays students in increasing order of marks, from lowest to highest.

---

### 2. Sorting in Ascending Order (ASC)

ASC is used to arrange records in ascending order.

For numbers:
- Lowest to highest.

For text:
- A to Z (alphabetical order).

For dates:
- Oldest to newest.

**Example:**

```sql
SELECT * FROM student1
ORDER BY marks ASC;
```

This displays students with the lowest marks first.

**Important:** ASC is the default sorting order in SQL. Therefore, writing ASC is optional.

The following queries produce the same sorting:

```sql
SELECT * FROM student1
ORDER BY marks ASC;

SELECT * FROM student1
ORDER BY marks;
```

---

### 3. Sorting in Descending Order (DESC)

DESC is used to arrange records in descending order.

For numbers:
- Highest to lowest.

For text:
- Z to A.

For dates:
- Newest to oldest.

**Example:**

```sql
SELECT * FROM student1
ORDER BY marks DESC;
```

This displays students with the highest marks first.

---

### 4. Sorting Using Multiple Columns

ORDER BY can be used with multiple columns to arrange records based on more than one sorting condition.

The first column gets the highest sorting priority.

The next column is considered when the values in the previous column are equal.

**Syntax:**

```sql
SELECT * FROM table_name
ORDER BY column1 ASC|DESC, column2 ASC|DESC;
```

**Example 1:**

```sql
SELECT * FROM student1
ORDER BY city ASC, marks DESC;
```

This query:

1. Sorts students according to city in ascending order (A to Z).
2. If multiple students belong to the same city, they are sorted according to marks in descending order (highest to lowest).

**Example 2:**

```sql
SELECT * FROM student1
ORDER BY marks ASC, city DESC;
```

This query:

1. Sorts students according to marks in ascending order.
2. If multiple students have the same marks, their cities are sorted in descending order.

**Important:**

ASC and DESC apply separately to the column immediately preceding them.

Writing DESC for one column does not automatically make all the other columns descending.

---

### 5. ORDER BY with LIMIT

ORDER BY can be combined with LIMIT to retrieve a specific number of records after sorting.

**Example:**

```sql
SELECT * FROM student1
ORDER BY marks DESC
LIMIT 3;
```

This query displays the top three students based on marks.

First, records are sorted from highest to lowest marks, and then only three records are displayed.

---

### 6. What are Aggregate Functions?

Aggregate functions are SQL functions that perform calculations on a group of rows and return a single result.

In simple words, aggregate functions help us calculate information such as total, average, minimum, maximum and number of records.

The five commonly used aggregate functions are:

1. COUNT()
2. SUM()
3. AVG()
4. MIN()
5. MAX()

---

### 7. COUNT() Function

The COUNT() function is used to count the number of rows or non-NULL values in a column.

**Syntax:**

```sql
SELECT COUNT(column_name)
FROM table_name;
```

**Example:**

```sql
SELECT COUNT(rollno)
FROM student1;
```

This query counts the number of non-NULL roll numbers in the student1 table.

**COUNT(*) Example:**

```sql
SELECT COUNT(*)
FROM student1;
```

This counts all rows in the table, including rows containing NULL values in other columns.

**COUNT(DISTINCT) Example:**

```sql
SELECT COUNT(DISTINCT city)
FROM student1;
```

This counts the number of unique cities present in the table.

**Important:**

- COUNT(*) counts all rows.
- COUNT(column_name) counts only non-NULL values in that column.
- COUNT(DISTINCT column_name) counts unique non-NULL values.

---

### 8. SUM() Function

The SUM() function is used to calculate the total of all numeric values in a column.

**Syntax:**

```sql
SELECT SUM(column_name)
FROM table_name;
```

**Example:**

```sql
SELECT SUM(marks)
FROM student1;
```

This query calculates the total marks of all students.

**Important:**

- SUM() works with numeric columns.
- NULL values are ignored.
- If there are no non-NULL values, SUM() returns NULL.

---

### 9. AVG() Function

The AVG() function is used to calculate the average of numeric values in a column.

Average is calculated by dividing the sum of values by the number of non-NULL values.

**Formula:**

Average = Sum of values / Number of non-NULL values

**Syntax:**

```sql
SELECT AVG(column_name)
FROM table_name;
```

**Example:**

```sql
SELECT AVG(marks)
FROM student1;
```

This query calculates the average marks of all students.

**Important:**

- AVG() works with numeric columns.
- NULL values are ignored.
- The result may contain decimal values.

---

### 10. MIN() Function

The MIN() function is used to find the smallest value present in a column.

**Syntax:**

```sql
SELECT MIN(column_name)
FROM table_name;
```

**Example:**

```sql
SELECT MIN(marks)
FROM student1;
```

This query returns the lowest marks obtained by a student.

**Important:**

- MIN() can be used with numeric and comparable values such as text and dates.
- NULL values are ignored.

---

### 11. MAX() Function

The MAX() function is used to find the largest value present in a column.

**Syntax:**

```sql
SELECT MAX(column_name)
FROM table_name;
```

**Example:**

```sql
SELECT MAX(marks)
FROM student1;
```

This query returns the highest marks obtained by a student.

**Important:**

- MAX() can be used with numeric and comparable values such as text and dates.
- NULL values are ignored.

---

### 12. Using Multiple Aggregate Functions Together

We can use multiple aggregate functions in a single SELECT statement to calculate different results from the same table.

**Example:**

```sql
SELECT
    COUNT(*) AS total_students,
    SUM(marks) AS total_marks,
    AVG(marks) AS average_marks,
    MIN(marks) AS lowest_marks,
    MAX(marks) AS highest_marks
FROM student1;
```

This query displays:

- Total number of students.
- Sum of all marks.
- Average marks.
- Lowest marks.
- Highest marks.

**Note:** AS is used to provide an alias (temporary display name) to a column or calculated result.

---

### 13. ORDER BY with Aggregate Functions

ORDER BY can also be used to sort the results of aggregate calculations.

For example:

```sql
SELECT city, AVG(marks)
FROM student1
GROUP BY city
ORDER BY AVG(marks) DESC;
```

This query:

1. Groups students according to their city.
2. Calculates the average marks for each city.
3. Sorts the cities according to average marks in descending order.

The city with the highest average marks appears first.

**Important:** GROUP BY is used here to calculate aggregate results separately for each city. It will be covered in detail in the next chapter.

---

### 14. Difference Between Aggregate Functions

| Function | Purpose                        |
|----------|--------------------------------|
| COUNT()  | Counts rows or non-NULL values |
| SUM()    | Calculates the total           |
| AVG()    | Calculates the average         |
| MIN()    | Finds the smallest value       |
| MAX()    | Finds the largest value        |

---

### 15. Important Points to Remember

1. ORDER BY is used to sort records.
2. ASC sorts values in ascending order and is the default.
3. DESC sorts values in descending order.
4. Multiple columns can be used in ORDER BY.
5. The first column has the highest sorting priority.
6. Aggregate functions perform calculations on multiple rows and return a single result.
7. COUNT(*) counts all rows.
8. COUNT(column_name) ignores NULL values.
9. SUM() calculates the total of numeric values.
10. AVG() calculates the average of non-NULL numeric values.
11. MIN() finds the smallest value.
12. MAX() finds the largest value.
13. Aggregate functions can be combined in a single SELECT statement.
14. ORDER BY can sort the results of aggregate calculations.

**Conclusion:**

ORDER BY helps arrange records in a required order, while aggregate functions help calculate useful information from table data. Both are important SQL features used for retrieving and analysing data.