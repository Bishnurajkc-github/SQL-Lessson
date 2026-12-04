# SQL-Lessson

A practical, hands-on project for learning SQL with SQLite, then using Python to connect to SQLite and execute SQL. The project supports learning through lesson scripts, practice exercises, database files, and reference notes.

## Learning progression and current status

**Learner progress** describes what has been learned. **Material availability** describes which lesson files exist; the two are tracked separately.

- **SQL fundamentals:** Lessons 1–30 completed. The SQL curriculum is paused after Lesson 30.
- **Python + SQLite:** Lesson 01, connecting Python to SQLite, completed. Lesson 02, using `execute()`, is the next learning step and is currently paused.
- **Flask + SQLite:** Planned after the Python + SQLite fundamentals.
- **SQLAlchemy and further application development:** Later roadmap stages.

The [SQL Lesson Index](docs/Sql/Progress/LESSON_INDEX.md) catalogs filenames and material availability. For example, its Lesson 30 Views entry is marked as partial material; that describes the file, not the learning completion reported above. The index also identifies the empty Lesson 22 placeholder.

## Getting started with SQL

The SQLite command-line program (`sqlite3`) is available in the current environment. From the project root, start a fresh in-memory database:

```powershell
sqlite3
```

At the SQLite prompt, load and inspect the first SQL lesson:

```text
.open :memory:
.read sql/lesson01_create-students-table.sql
.tables
.schema students
```

Use the [SQL Lesson Index](docs/Sql/Progress/LESSON_INDEX.md) to find lesson topics, current filenames, and supplemental exercises. Keep the SQLite session open while working through related lessons so the in-memory database and its tables remain available.

## Python + SQLite

The `py-sql/` folder currently contains the Lesson 01 connection example. From the project root, run:

```powershell
python py-sql/le_01_connect.py
```

This lesson connects to `databases/students.db`, creates a cursor, and closes the connection. The [Python + SQLite reference](docs/Python-Sqlite/PYTHON_SQLITE_REFERENCE.md) outlines topics including `execute()`. The file `py-sql/le_02_execute.py` exists but is currently an empty placeholder, so its lesson material is not yet available.

The learning path connects SQL knowledge to Python’s `sqlite3` module, then to the planned Flask + SQLite stage. SQLAlchemy and broader application development are later stages of the project roadmap.

## Repository layout

- `sql/` — numbered SQLite lesson scripts and supplemental practice exercises.
- `databases/` — SQLite files, including `school.db`, `courses.db`, `students.db`, `book.db`, and `books_backup.db`.
- `py-sql/` — Python + SQLite lesson files; currently contains the Lesson 01 connection example.
- `docs/Core/` — project context, teaching standards, and the long-term technology roadmap.
- `docs/Sql/Progress/` — SQL lesson index, learner progress, project history, and notes.
- `docs/Python-Sqlite/` — Python + SQLite reference material.
- `docs/References/` — SQL revision and other reference notes.

- `share_docs.ps1` — collects Markdown files under `docs/` into a text export.
- `all_docs_for_chatgpt.txt` — generated documentation export.

## Assumptions

- The SQLite and Python commands were checked for availability in the current environment but were not executed.
- `.open :memory:` avoids relying on an existing database or introducing a new project database file for the SQL getting-started example.
