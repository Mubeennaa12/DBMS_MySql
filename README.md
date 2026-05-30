#  DBMS experiments

Welcome to the ** DBMS Lab Exercises** repository! This project contains a structured collection of SQL scripts, queries, views, stored procedures, and triggers developed for a college-level **Database Management Systems (DBMS)** lab course. 

The queries are designed to run on the standard **University Database Schema** (popularized by Silberschatz, Korth, and Sudarshan's seminal textbook *"Database System Concepts"*).

---

## 📁 Repository Structure 


| Week File | Topic Covered | Key SQL Concepts Demonstrated |
| :--- | :--- | :--- |
| 📄 [`week1.sql`](file:///d:/dbms%20cllg/week1.sql) | **Data Definition Language (DDL)** | Table creation (`prereq`), primary and foreign key constraints, altering tables (renaming/adding/dropping/modifying columns). |
| 📄 [`week2.sql`](file:///d:/dbms%20cllg/week2.sql) | **DDL Continuation & Constraints** | Refining schemas, dropping tables, referencing foreign keys with `ON DELETE CASCADE`. |
| 📄 [`week3.sql`](file:///d:/dbms%20cllg/week3.sql) | **Data Manipulation Language (DML) & Basic Operators** | `SELECT`, `INSERT`, `UPDATE`, `DELETE`, NULL checking, renaming aliases, string pattern matching (`LIKE`), set operations (`UNION`, `INTERSECT`, `EXCEPT`). |
| 📄 [`week5.sql`](file:///d:/dbms%20cllg/week5.sql) | **Aggregation, Sorting & Subqueries** | `GROUP BY`, `HAVING`, `ORDER BY`, aggregate functions (`AVG`, `SUM`, `COUNT`, `MAX`, `MIN`), subqueries (`IN`, `NOT IN`, `SOME`, `ALL`, `EXISTS`, `NOT EXISTS`). |
| 📄 [`week 6.sql`](file:///d:/dbms%20cllg/week%206.sql) | **Join Expressions & Virtual Views** | `CROSS JOIN`, `INNER JOIN`, `NATURAL JOIN`, `LEFT/RIGHT OUTER JOIN`, creating virtual views, inserting into views. |
| 📄 [`week 9.sql`](file:///d:/dbms%20cllg/week%209.sql) | **Procedural SQL: UDFs, Stored Procedures & Triggers** | `DELIMITER` custom settings, User-Defined Functions (UDFs), Stored Procedures, Active Databases via `TRIGGER` (`After update on takes`). |

---

## 🏛️ The University Database Schema

The queries in this repository interact with the classic **University Schema**, which models an academic institution. Key entities include:

- **`classroom`**: Room location and capacity details.
- **`department`**: Department names, budgets, and administrative buildings.
- **`course`**: Class titles, offering department, and credits.
- **`instructor`**: Faculty information including ID, name, department, and salary.
- **`section`**: Concrete sessions/timeslots for courses in a semester.
- **`teaches`**: Mapping between instructors and the sections they teach.
- **`student`**: Student enrollment profiles with total credits earned.
- **`takes`**: Registration and grades assigned to students for specific sections.
- **`advisor`**: Student-faculty mentorship associations.
- **`prereq`**: Course prerequisites.

```mermaid
erDiagram
    DEPARTMENT ||--o{ COURSE : "offers"
    DEPARTMENT ||--o{ INSTRUCTOR : "member_of"
    DEPARTMENT ||--o{ STUDENT : "enrolled_in"
    COURSE ||--o{ SECTION : "has"
    COURSE ||--o{ PREREQ : "has_prereq"
    INSTRUCTOR ||--o{ TEACHES : "conducts"
    SECTION ||--o{ TEACHES : "conducted_by"
    STUDENT ||--o{ TAKES : "registers"
    SECTION ||--o{ TAKES : "registered_in"
    STUDENT }o--o| INSTRUCTOR : "advised_by"
```

---

## ⚙️ Setup and Execution Guide

### Prerequisites
To execute these scripts, you need:
- **MySQL Server** (v8.0+ recommended) or any relational database engine supporting MySQL syntax.
- The university database instance initialized (typically using a `university.sql` schema script).

### Running Scripts
1. Open your terminal or MySQL command line client.
2. Log into your database:
   ```bash
   mysql -u your_username -p
   ```
3. Initialize the university database context:
   ```sql
   USE university;
   ```
4. Run any of the SQL scripts in this repository using the `source` command:
   ```sql
   SOURCE path/to/week1.sql;
   ```

---

## 🛡️ License

This repository is for educational and learning purposes. Feel free to use the SQL queries to study relational database mechanics, set theory applications, and active database structures!
