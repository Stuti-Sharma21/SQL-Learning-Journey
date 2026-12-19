# SQL Learning Journey

## 2. WHERE Clause and LIMIT Clause

### 1. What is the WHERE Clause?

The WHERE clause is used to filter records from a table based on a specified condition.

It retrieves only those rows that satisfy the given condition.

In simple words, WHERE helps us find specific records instead of displaying the entire table.

**Syntax:**

```sql
SELECT column_name
FROM table_name
WHERE condition;
```

**Example:**

```sql
SELECT * FROM student1
WHERE city = 'Pune';
```

This query displays only those students who belong to Pune.

Here, `city = 'Pune'` is the condition.

**Important:**

- WHERE is used to filter individual rows.
- It can be used with SELECT, UPDATE and DELETE statements.
- Multiple conditions can be combined using logical operators.
- String values are generally written inside single quotes.

---

### 2. Types of Operators Used with WHERE

Operators are symbols or keywords used to perform operations or compare values in SQL.

The main categories of operators are:

1. Arithmetic Operators
2. Comparison Operators
3. Logical Operators
4. Bitwise Operators

---

### 3. Arithmetic Operators

Arithmetic operators are used to perform mathematical calculations on numeric values.

The main arithmetic operators are:

| Operator | Meaning             | Example    |
|---       |---                  |---         |
| +        | Addition            | marks + 10 |
| -        | Subtraction         | marks - 10 |
| *        | Multiplication      | marks * 2  |
| /        | Division            | marks / 2  |
| %        | Modulus (remainder) | marks % 2  |

**Examples using WHERE:**

**1. Addition (+)**

```sql
SELECT * FROM student1
WHERE marks + 20 > 90;
```

This query selects students whose marks, after adding 20, are greater than 90.

**2. Subtraction (-)**

```sql
SELECT * FROM student1
WHERE marks - 10 > 70;
```

This query selects students whose marks after subtracting 10 are greater than 70.

**3. Multiplication (*)**

```sql
SELECT * FROM student1
WHERE marks * 2 > 150;
```

This query selects students whose marks multiplied by 2 are greater than 150.

**4. Division (/)**

```sql
SELECT * FROM student1
WHERE marks / 2 > 40;
```

This query selects students whose marks divided by 2 are greater than 40.

**5. Modulus (%)**

The modulus operator returns the remainder after division.

```sql
SELECT * FROM student1
WHERE marks % 2 != 0;
```

This query selects students whose marks are odd numbers.

**Important:** Arithmetic operators perform calculations. They do not directly filter records; the WHERE condition determines which calculated results satisfy the condition.

---

### 4. Comparison Operators

Comparison operators are used to compare two values.

They return a TRUE, FALSE or UNKNOWN result, which SQL uses when evaluating conditions.

| Operator | Meaning                 |
|---       |---                      |
| =        | Equal to                |
| !=       | Not equal to            |
| <>       | Not equal to            |
| >        | Greater than            |
| <        | Less than               |
| >=       | Greater than or equal to|
| <=       | Less than or equal to   |

**Examples:**

**1. Equal to (=)**

```sql
SELECT * FROM student1
WHERE city = 'Delhi';
```

Displays students who belong to Delhi.

**2. Not equal to (!= or <>)**

```sql
SELECT * FROM student1
WHERE grade != 'A';
```

Displays students whose grade is not A.

**3. Greater than (>)**

```sql
SELECT * FROM student1
WHERE marks > 80;
```

Displays students who scored more than 80 marks.

**4. Less than (<)**

```sql
SELECT * FROM student1
WHERE marks < 50;
```

Displays students who scored less than 50 marks.

**5. Greater than or equal to (>=)**

```sql
SELECT * FROM student1
WHERE marks >= 80;
```

Displays students who scored 80 or more marks.

**6. Less than or equal to (<=)**

```sql
SELECT * FROM student1
WHERE marks <= 50;
```

Displays students who scored 50 or fewer marks.

---

### 5. Logical Operators

Logical operators are used to combine multiple conditions or reverse a condition.

They help us filter records based on more than one requirement.

The three main logical operators are:

1. AND
2. OR
3. NOT

#### A. AND Operator

The AND operator returns TRUE only when ALL the specified conditions are TRUE.

If even one condition is FALSE, the complete condition becomes FALSE.

**Truth Table:**

| Condition 1 | Condition 2 | Result |
|---          |---          |---     |
| TRUE        | TRUE        | TRUE   |
| TRUE        | FALSE       | FALSE  |
| FALSE       | TRUE        | FALSE  |
| FALSE       | FALSE       | FALSE  |

**Syntax:**

```sql
SELECT * FROM table_name
WHERE condition1 AND condition2;
```

**Example:**

```sql
SELECT * FROM student1
WHERE city = 'Delhi' AND marks > 80;
```

This query displays only students who satisfy BOTH conditions:

- They must belong to Delhi.
- Their marks must be greater than 80.

If a student belongs to Delhi but has marks below or equal to 80, that student will not be displayed.

**Using multiple AND conditions:**

```sql
SELECT * FROM student1
WHERE city = 'Delhi'
AND marks > 80
AND grade = 'A';
```

Here, all three conditions must be TRUE.

#### B. OR Operator

The OR operator returns TRUE if AT LEAST ONE of the specified conditions is TRUE.

The result becomes FALSE only when all conditions are FALSE.

**Truth Table:**

| Condition 1 | Condition 2 | Result |
|---          |---          |---     |
| TRUE        | TRUE        | TRUE   |
| TRUE        | FALSE       | TRUE   |
| FALSE       | TRUE        | TRUE   |
| FALSE       | FALSE       | FALSE  |

**Syntax:**

```sql
SELECT * FROM table_name
WHERE condition1 OR condition2;
```

**Example:**

```sql
SELECT * FROM student1
WHERE city = 'Mumbai' OR marks > 80;
```

This query displays students who satisfy at least one of these conditions:

- They belong to Mumbai.
- They scored more than 80 marks.

A student satisfying both conditions will also be displayed.

**Using multiple OR conditions:**

```sql
SELECT * FROM student1
WHERE city = 'Delhi'
OR city = 'Mumbai'
OR city = 'Pune';
```

This query displays students belonging to any of the three cities.

#### C. NOT Operator

The NOT operator reverses the result of a condition.

- TRUE becomes FALSE.
- FALSE becomes TRUE.

**Truth Table:**

| Condition | NOT Condition |
|---|---|
| TRUE | FALSE |
| FALSE | TRUE |

**Syntax:**

```sql
SELECT * FROM table_name
WHERE NOT condition;
```

**Example:**

```sql
SELECT * FROM student1
WHERE NOT city = 'Mumbai';
```

This query displays students who do NOT belong to Mumbai.

Another way of writing the same condition is:

```sql
SELECT * FROM student1
WHERE city != 'Mumbai';
```

**Important:** NOT can also be used with IN and BETWEEN.

```sql
SELECT * FROM student1
WHERE city NOT IN ('Delhi', 'Mumbai');
```

This displays students whose city is neither Delhi nor Mumbai.

---

### 6. Combining Logical Operators

We can combine AND, OR and NOT in the same WHERE clause to create more complex conditions.

**Example:**

```sql
SELECT * FROM student1
WHERE city = 'Delhi' OR city = 'Mumbai'
AND marks > 80;
```

**Important: Operator Precedence**

SQL evaluates AND before OR when parentheses are not used.

Therefore, the above query is interpreted as:

```sql
WHERE city = 'Delhi'
OR (city = 'Mumbai' AND marks > 80);
```

If we want to first check whether a student belongs to Delhi or Mumbai and then check whether their marks are greater than 80, we should use parentheses.

```sql
SELECT * FROM student1
WHERE (city = 'Delhi' OR city = 'Mumbai')
AND marks > 80;
```

Here:

1. SQL first evaluates the condition inside parentheses.
2. It checks whether the city is Delhi or Mumbai.
3. It then checks whether marks are greater than 80.
4. Both conditions must be satisfied.

**Important:** Always use parentheses when combining multiple logical operators if you want to make the intended order clear.

---

### 7. Special Operators Used with WHERE

Apart from arithmetic, comparison and logical operators, SQL provides some useful operators for filtering records.

#### A. BETWEEN Operator

The BETWEEN operator is used to select values within a specified range.

It includes both the starting and ending values.

**Syntax:**

```sql
SELECT * FROM table_name
WHERE column_name BETWEEN value1 AND value2;
```

**Example:**

```sql
SELECT * FROM student1
WHERE marks BETWEEN 80 AND 90;
```

This query displays students whose marks are between 80 and 90, including both 80 and 90.

#### B. IN Operator

The IN operator is used to check whether a value matches any value in a specified list.

**Syntax:**

```sql
SELECT * FROM table_name
WHERE column_name IN (value1, value2, value3);
```

**Example:**

```sql
SELECT * FROM student1
WHERE city IN ('Pune', 'Mumbai');
```

This query displays students belonging to either Pune or Mumbai.

#### C. NOT IN Operator

NOT IN is used to exclude values present in a specified list.

**Example:**

```sql
SELECT * FROM student1
WHERE city NOT IN ('Pune', 'Mumbai');
```

This query displays students who do not belong to Pune or Mumbai.

#### D. LIKE Operator

The LIKE operator is used to search for a particular pattern in a column.

It is commonly used with wildcard characters.

Two important wildcard characters are:

| Wildcard | Meaning |
|---|---|
| % | Represents zero or more characters |
| _ | Represents exactly one character |

**Examples:**

**1. Names starting with A:**

```sql
SELECT * FROM student1
WHERE name LIKE 'A%';
```

**2. Names ending with A:**

```sql
SELECT * FROM student1
WHERE name LIKE '%A';
```

**3. Names containing the letter A:**

```sql
SELECT * FROM student1
WHERE name LIKE '%A%';
```

**4. Names having exactly five characters:**

```sql
SELECT * FROM student1
WHERE name LIKE '_____';
```

#### E. IS NULL and IS NOT NULL

NULL represents a missing or unknown value.

To check whether a column contains NULL values, we use IS NULL instead of the equal-to operator.

**Example:**

```sql
SELECT * FROM student1
WHERE grade IS NULL;
```

This displays students whose grade is NULL.

To display records where the grade is not NULL:

```sql
SELECT * FROM student1
WHERE grade IS NOT NULL;
```

**Important:** We should not use `= NULL` or `!= NULL` to check for NULL values.

---

### 8. Bitwise Operators

Bitwise operators perform operations on the individual binary bits of integer values.

Unlike logical operators, which work with conditions such as TRUE and FALSE, bitwise operators work directly with binary representations of numbers.

The main bitwise operators in MySQL are:

| Operator | Meaning                 |
|---       |---                      |
| &        | Bitwise AND             |
| \|       | Bitwise OR              |
| ^        | Bitwise XOR             |
| ~        | Bitwise NOT (complement)|
| <<       | Left shift              |
| >>       | Right shift             |

**Understanding Bitwise Operators:**

Consider two numbers:

A = 5 = 0101 (binary)

B = 3 = 0011 (binary)

#### A. Bitwise AND (&)

Returns 1 only when both corresponding bits are 1.

```text
  0101
& 0011
------
  0001
```

Result = 1

#### B. Bitwise OR (|)

Returns 1 when at least one corresponding bit is 1.

```text
  0101
| 0011
------
  0111
```

Result = 7

#### C. Bitwise XOR (^)

Returns 1 when the corresponding bits are different.

```text
  0101
^ 0011
------
  0110
```

Result = 6

#### D. Bitwise NOT (~)

Reverses every bit.

In MySQL, the result is represented as an unsigned 64-bit integer.

For example:

```sql
SELECT ~5;
```

#### E. Left Shift (<<)

Shifts the bits towards the left by the specified number of positions.

```sql
SELECT 5 << 1;
```

Result = 10

#### F. Right Shift (>>)

Shifts the bits towards the right by the specified number of positions.

```sql
SELECT 5 >> 1;
```

Result = 2

**Examples of Bitwise Operators in SQL:**

```sql
SELECT 5 & 3;
SELECT 5 | 3;
SELECT 5 ^ 3;
SELECT ~5;
SELECT 5 << 1;
SELECT 5 >> 1;
```

**Important:**

- Bitwise operators work on the binary representation of integer values.
- They are different from logical operators.
- They are mainly used in low-level operations, bit flags and permission handling.
- They are less commonly used in ordinary database filtering queries.

---

### 9. LIMIT Clause

The LIMIT clause is used to restrict the number of rows returned by a SELECT statement.

In simple words, LIMIT controls how many records we want to display.

**Syntax:**

```sql
SELECT * FROM table_name
LIMIT number;
```

**Example:**

```sql
SELECT * FROM student1
LIMIT 3;
```

This query displays only the first three rows from the result.

#### LIMIT with WHERE

LIMIT can be combined with WHERE to filter records and then restrict the number of rows displayed.

**Example:**

```sql
SELECT * FROM student1
WHERE city = 'Delhi'
LIMIT 2;
```

This query:

1. Selects students belonging to Delhi.
2. Displays only the first two matching rows.

#### LIMIT with ORDER BY

LIMIT can also be combined with ORDER BY to retrieve a specific number of records after sorting.

**Example:**

```sql
SELECT * FROM student1
ORDER BY marks DESC
LIMIT 3;
```

This query displays the three students with the highest marks.

#### LIMIT with OFFSET

OFFSET specifies how many rows should be skipped before displaying the required number of rows.

**Syntax:**

```sql
SELECT * FROM table_name
LIMIT number OFFSET number;
```

**Example:**

```sql
SELECT * FROM student1
ORDER BY marks DESC
LIMIT 2 OFFSET 1;
```

This query:

1. Sorts students by marks in descending order.
2. Skips the first row.
3. Displays the next two rows.

**Important:** When using LIMIT to retrieve a specific set of records, ORDER BY is recommended so that the result has a predictable order.

---

### 10. Important Points to Remember

1. WHERE filters individual records based on a condition.
2. Arithmetic operators perform mathematical calculations.
3. Comparison operators compare two values.
4. AND requires all conditions to be TRUE.
5. OR requires at least one condition to be TRUE.
6. NOT reverses a condition.
7. AND has higher precedence than OR.
8. Parentheses can be used to control the order of logical operations.
9. BETWEEN includes both boundary values.
10. IN checks values against a specified list.
11. LIKE is used for pattern matching.
12. IS NULL checks for missing or unknown values.
13. Bitwise operators perform operations on binary bits.
14. LIMIT restricts the number of rows returned.
15. LIMIT can be combined with WHERE and ORDER BY.

**Conclusion:**

The WHERE clause is used to filter records based on specified conditions, while operators help us create different types of conditions. The LIMIT clause restricts the number of records displayed. Together, these features make retrieving specific data from a database easier and more efficient.