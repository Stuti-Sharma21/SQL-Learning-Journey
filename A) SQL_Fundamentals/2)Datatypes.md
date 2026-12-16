# SQL Data Types

## 1. What are Data Types?

Data types define the type of data that can be stored in a column of a database table.

Every column must have a data type that determines what kind of values it can store.

For example:
- A person's age is stored as an integer.
- A person's name is stored as text.
- A person's salary can be stored as a decimal number.
- A person's date of birth is stored as a date.

## 2. Categories of SQL Data Types

### A. Numeric Data Types

These are used to store numerical values.

| Data Type    | Description                                              | Example     |
|---           |---                                                       |---          |
| INT          | Stores whole numbers                                     | 20, 100, -5 |
| TINYINT      | Stores small whole numbers                               | 1, 100      |
| BIGINT       | Stores large whole numbers                               | 9876543210  |
| FLOAT        | Stores approximate decimal values                        | 3.14        |
| DOUBLE       | Stores approximate decimal values with greater precision | 123.456789  |
| DECIMAL(p,s) | Stores exact decimal values                              | DECIMAL(10,2)|

**Understanding DECIMAL(p,s):**

- p = Total number of digits.
- s = Number of digits after the decimal point.

Example: DECIMAL(10,2) can store values such as 12345678.90.

### B. String Data Types

These are used to store text, characters and strings.

| Data Type | Description           | Example              |
|---        |---                    |---                   |
| CHAR(n)   | Fixed-length string   | CHAR(5)              |
| VARCHAR(n)| Variable-length string| VARCHAR(50)          |
| TEXT      | Stores longer text    | Description, address |

**Difference between CHAR and VARCHAR:**

- CHAR has a fixed length. uses full space which is given even if the word is not long remaining space  is held
- VARCHAR has a variable length up to the specified maximum. if less space is used then what is specified it will be released

Example:

```sql
      name CHAR(10);
      city VARCHAR(30);
```
-

If we store 'Sam' in CHAR(10), the column has a fixed length of 10 characters.

VARCHAR(30) can store a string of up to 30 characters.

### C. Date and Time Data Types

These are used to store date and time information.

| Data Type | Description                                                | Example              |
|---        |---                                                         |---                   |
| DATE      | Stores date                                                | '2026-12-16'         |
| TIME      | Stores time                                                | '10:30:00'           |
| DATETIME  | Stores date and time                                       | '2026-12-16 10:30:00'|
| TIMESTAMP | Stores a date and time value, commonly used for tracking
             time-related events                                         |'2026-12-16 10:30:00' |
| YEAR      | Stores a year                                              | 2026                 |

### D. Other Data Types

| Data Type | Description                                                  |
|---        |---                                                           |
| BOOLEAN   | Represents TRUE or FALSE (in MySQL, an alias for TINYINT(1)) |
| BLOB      | Stores binary data such as images or files                   |

## 3. Choosing the Correct Data Type

Example: Consider a Student table.

| Column        | Suitable Data Type | Reason                                                      |
|--            -|---                 |---                                                          |
| student_id    | INT                | Stores numeric ID                                           |
| name          | VARCHAR(50)        | Stores student name                                         |
| age           | INT                | Stores whole number                                         |
| percentage    | DECIMAL(5,2)       | Stores exact decimal value                                  |
| date_of_birth | DATE               | Stores date                                                 |
| phone_number  | VARCHAR(15)        | Stores digits as text, preserving leading zeros and symbols |

**Important:** A phone number should generally not use INT because we do not perform mathematical calculations on it.

## 4. Important Points to Remember

1. Every table column has a data type.
2. INT is used for whole numbers.
3. DECIMAL is useful when exact decimal precision is required, such as money.
4. VARCHAR is used for variable-length text.
5. CHAR is used for fixed-length text.
6. DATE stores date values.
7. DATETIME stores both date and time.
8. The choice of data type affects how data is stored and validated.

## 5. Quick Revision

- Numeric → INT, FLOAT, DOUBLE, DECIMAL
- String → CHAR, VARCHAR, TEXT
- Date and Time → DATE, TIME, DATETIME, TIMESTAMP, YEAR
- Other → BOOLEAN, BLOB