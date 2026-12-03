# SQL Lesson Index

This index records lesson topics, filenames, and whether lesson material is available. It does **not** record learner completion; see `LEARNING_PROGRESS.md` for learner progress.

Material status:

- **Available**: a SQL lesson file exists.
- **Partial**: a lesson file exists, but its contents indicate the lesson is unfinished.
- **Planned**: the lesson is in the curriculum, but no lesson file exists yet.
- **Supplemental**: supporting setup or practice material, not a separate main lesson.

## Section 1 — SQL Foundations

| Lesson | Topic | SQL file | Material status |
|---:|---|---|---|
| 1 | Create students table | `sql/lesson01_create-students-table.sql` | Available |
| 2 | Insert records | `sql/lesson02_insert-records.sql` | Available |
| 3 | Basic SELECT queries | `sql/lesson03_select-queries.sql` | Available |
| 4 | WHERE conditions | `sql/lesson04_where-conditions.sql` | Available |
| 5 | AND and OR conditions | `sql/lesson05_and-or-conditions.sql` | Available |
| 6 | NOT operator | `sql/lesson06_not-operator.sql` | Available |
| 7 | Comparison operators | `sql/lesson07_comparison-operators.sql` | Available |
| 8 | LIKE pattern matching | `sql/lesson08_like-pattern-matching.sql` | Available |
| 9 | ORDER BY | `sql/lesson09_order-by.sql` | Available |
| 10 | LIMIT | `sql/lesson10_limit.sql` | Available |
| 11 | DISTINCT | `sql/lesson11_distinct.sql` | Available |
| 12 | Aggregate functions | `sql/lesson12_aggregate-functions.sql` | Available |
| 13 | GROUP BY | `sql/lesson13_group-by.sql` | Available |
| 14 | HAVING | `sql/lesson14_having.sql` | Available |
| 15 | NULL, IS NULL, IS NOT NULL | `sql/lesson15_null-conditions.sql` | Available |
| 16 | UPDATE | `sql/lesson16_update.sql` | Available |
| 17 | DELETE examples using the students table | `sql/lesson17_delete-practice.sql` | Available — supplemental DELETE practice; Lesson 22 is the main DELETE lesson |
| 18 | ALTER TABLE introduction | `sql/lesson18_alter-table-introduction.sql` | Available |
| 19 | ADD COLUMN | `sql/lesson19_add-column.sql` | Available |
| 20 | RENAME COLUMN | `sql/lesson20_rename-column.sql` | Available |
| 21 | RENAME TABLE, with a DROP TABLE example | `sql/lesson21_rename-table.sql` | Available — Lesson 23 is the dedicated DROP TABLE lesson |

### Supplemental foundations material

| Material | Topic | SQL file | Material status |
|---|---|---|---|
| Lesson 11 setup | Adds city and marks columns and sample data for later lessons; not a separate numbered lesson | `sql/lesson11A_add-city-and-marks.sql` | Available — supplemental setup |
| Practice Set 1, exercises 1–5 | Books table and introductory SQL practice | `sql/lesson21a_practice-exercises-01-05.sql` | Available — supplemental exercises |
| Practice Set 1, exercises 6–10 | Includes BETWEEN and other query practice | `sql/lesson21b_practice-exercises-06-10.sql` | Available — supplemental exercises |
| Practice Set 1, exercises 11–15 | Includes COUNT() and other query practice | `sql/lesson21c_practice-exercises-11-15.sql` | Available — supplemental exercises |
| Practice Set 1, exercises 16–20 | Includes WHERE with COUNT() and other query practice | `sql/lesson21d_practice-exercises-16-20.sql` | Available — supplemental exercises |

## Section 2 — Data Changes and Relationships

| Lesson | Topic | SQL file | Material status |
|---:|---|---|---|
| 22 | DELETE (main lesson) | `sql/lesson22_delete.sql` | Available — self-contained lesson |
| 23 | DROP TABLE | `sql/lesson23_drop-table.sql` | Available |
| 24 | Relationships introduction | `sql/lesson24_relationships.sql` | Available |
| 25 | Foreign keys | `sql/lesson25_foreign-key.sql` | Available |

`sql/lesson22.sql` is a zero-byte placeholder and contains no lesson material. It is not a separate lesson entry.

## Section 3 — JOINs

| Lesson | Topic | SQL file | Material status |
|---:|---|---|---|
| 26 | INNER JOIN | `sql/lesson26_inner-joins.sql` | Available |
| 27 | LEFT JOIN | `sql/lesson27_left-joins.sql` | Available |
| 28 | SELF JOIN | `sql/lesson28_self-joins.sql` | Available |

## Section 4 — Subqueries

| Lesson | Topic | SQL file | Material status |
|---:|---|---|---|
| 29 | Introduction to subqueries | `sql/lesson29_subqueries-introduction.sql` | Available |
| 29A | IN and NOT IN subqueries | `sql/lesson29A_in-and-not-in-subqueries.sql` | Available |
| 29B | Scalar subqueries | `sql/lesson29B_scalar-subqueries.sql` | Available |
| 29C | EXISTS and NOT EXISTS | `sql/lesson29C_exists-and-not-exists-subqueries.sql` | Available |
| 29D | Correlated subqueries | `sql/lesson29D_correlated-subqueries.sql` | Available |

## Section 5 — Database Objects

| Lesson | Topic | SQL file | Material status |
|---:|---|---|---|
| 30 | Views | `sql/lesson30_views.sql` | Partial — the file ends at “Lesson 30 - Part 1” |
| 31 | Indexes | — | Planned — lesson file not created |

## Section 6 — Further SQL Topics

Proposed topics without assigned lesson numbers or files:

- Proposed topic: Transactions — no lesson file yet.
- Advanced GROUP BY and HAVING
- CASE
- UNION and UNION ALL
- Common table expressions (WITH)
- Window functions
- Triggers
- Practice projects

## Standardized filename mapping

The lesson tables above list the current filenames. This table records the previous names and their standardized replacements.

| Previous filename | Current filename |
|---|---|
| `lesson01.sql` | `lesson01_create-students-table.sql` |
| `lesson02.sql` | `lesson02_insert-records.sql` |
| `lesson03.sql` | `lesson03_select-queries.sql` |
| `lesson04.sql` | `lesson04_where-conditions.sql` |
| `lesson05.sql` | `lesson05_and-or-conditions.sql` |
| `lesson06.sql` | `lesson06_not-operator.sql` |
| `lesson07.sql` | `lesson07_comparison-operators.sql` |
| `lesson08.sql` | `lesson08_like-pattern-matching.sql` |
| `lesson09.sql` | `lesson09_order-by.sql` |
| `lesson10.sql` | `lesson10_limit.sql` |
| `lesson11.sql` | `lesson11_distinct.sql` |
| `lesson11A.sql` (supplemental setup) | `lesson11A_add-city-and-marks.sql` |
| `lesson12.sql` | `lesson12_aggregate-functions.sql` |
| `lesson13.sql` | `lesson13_group-by.sql` |
| `lesson14.sql` | `lesson14_having.sql` |
| `lesson15.sql` | `lesson15_null-conditions.sql` |
| `lesson16.sql` | `lesson16_update.sql` |
| `lesson17.sql` (supplemental DELETE practice) | `lesson17_delete-practice.sql` |
| `lesson18.sql` | `lesson18_alter-table-introduction.sql` |
| `lesson19.sql` | `lesson19_add-column.sql` |
| `lesson20.sql` | `lesson20_rename-column.sql` |
| `lesson21.sql` | `lesson21_rename-table.sql` |
| `lesson21a_exercise1.sql` (supplemental exercises) | `lesson21a_practice-exercises-01-05.sql` |
| `lesson21b_exercise2.sql` (supplemental exercises) | `lesson21b_practice-exercises-06-10.sql` |
| `lesson21c_exercise3.sql` (supplemental exercises) | `lesson21c_practice-exercises-11-15.sql` |
| `lesson21d_exercise4.sql` (supplemental exercises) | `lesson21d_practice-exercises-16-20.sql` |
| `lesson29_intro-subquery.sql` | `lesson29_subqueries-introduction.sql` |
| `lesson29A_IN&Not-subquery.sql` | `lesson29A_in-and-not-in-subqueries.sql` |
| `lesson29C_exists-not-exists.sql` | `lesson29C_exists-and-not-exists-subqueries.sql` |
