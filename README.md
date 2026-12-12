# Student Management System (MySQL)

A beginner-friendly relational database project demonstrating how a college can organize student records, departments, courses, enrollments, and assessment marks using MySQL.

## Project overview
This educational project models a small academic record system and demonstrates:
- Relational database design with primary and foreign keys
- Unique constraints, CHECK constraints, and indexes
- Sample data for repeatable testing
- CRUD examples (INSERT, SELECT, UPDATE, DELETE)
- INNER JOIN and LEFT JOIN
- Aggregate functions such as COUNT and AVG
- Subqueries, views, and window functions

## Database design
The database contains five tables:

| Table | Purpose |
| --- | --- |
| departments | Academic departments |
| students | Student details and department |
| courses | Course catalogue |
| enrollments | Student-course registrations by term |
| assessments | Marks for assessments attached to an enrollment |

Relationships:
- One department can have many students.
- One department can offer many courses.
- Students and courses have a many-to-many relationship through enrollments.
- Each enrollment can have multiple assessment records.

## Repository structure
```
Student-Management-System-SQL/
├── README.md
├── database_schema.sql
├── sample_data.sql
└── sql_queries.sql
```

## Requirements
- MySQL 8.0 or later
- MySQL Workbench, phpMyAdmin, or MySQL command-line client

## Setup and run
Run these scripts in order:
1. `database_schema.sql` — creates the database and tables.
2. `sample_data.sql` — inserts demonstration records.
3. `sql_queries.sql` — runs example reports and query exercises.

Using the MySQL command line:
```bash
mysql -u root -p < database_schema.sql
mysql -u root -p < sample_data.sql
mysql -u root -p < sql_queries.sql
```

## Example questions answered
- Which students belong to each department?
- How many students are in each department?
- Which courses has each student enrolled in?
- What is the average score for each course?
- Which students scored above the overall average?
- How can students be ranked by average assessment marks?

## Notes
- All names, contact details, and marks in the sample dataset are fictional.
- This is an educational demonstration, not a production-ready student information system.
- The INSERT, UPDATE, and DELETE examples are commented out so they do not modify the sample dataset unless deliberately enabled.

## Author
Nilesh Kumar Singh
