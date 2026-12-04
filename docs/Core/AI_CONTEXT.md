# AI_CONTEXT.md — SQL Learning (Parent & Daughter)

## Purpose and Project Background

SQL-Lessson is a practical learning project for two learners:

- **Parent:** Learning SQL, Python, SQLite and Flask to build a foundation for full-stack application development and to support the daughter's learning.
- **Daughter:** Learning practical SQLite alongside Grade 10 Computer Science studies.

The project emphasizes understanding database concepts through hands-on practice rather than memorizing syntax.

## Learning Goals

- Understand relational databases and SQL concepts.
- Develop logical thinking through practical exercises.
- Connect SQL with Python, Flask and SQLAlchemy.
- Build confidence designing, querying and maintaining databases.
- Develop practical skills for real-world applications.

## Learning Environment

The project is used in VS Code and SQLite, both locally and through GitHub Codespaces. Codespaces also supports browser-based work from a Chromebook.

Run commands from the project root unless a lesson says otherwise. Project materials are organized in these folders:

```text
SQL-Lessson/
├── databases/
├── docs/
│   ├── Core/
│   ├── Python-Sqlite/
│   ├── References/
│   └── Sql/Progress/
├── py-sql/
├── sql/
└── README.md
```

Key Python + SQLite files include `py-sql/le_01_connect.py` and `py-sql/le_02_execute.py` through `py-sql/le_06_delete.py`. The latter five files currently exist as empty placeholders; a filename alone does not mean lesson material is complete.

## SQL Workflow

From the project root, start SQLite and open the persistent SQL practice database:

```text
sqlite3
.open databases/school.db
.read sql/lesson01_create-students-table.sql
.tables
.schema students
```

The project also has `databases/students.db`. The Python connection example uses that database; the SQL workflow above uses `databases/school.db`.

Use `.read` to run SQL lessons. The lesson index lists topics, current filenames and SQL material availability:

- [`docs/Sql/Progress/LESSON_INDEX.md`](../Sql/Progress/LESSON_INDEX.md)

SQL lesson files should explain the purpose of each example, show the SQL before running it, display results, explain those results and include practice when useful. Follow the detailed [SQL teaching standards](SQL_TEACHING_STANDARDS.md).

## Python + SQLite Workflow and Teaching

Run Python lessons from the project root. For example:

```powershell
python py-sql/le_01_connect.py
```

Python lessons should explain the concept, show the important code, run it, display and explain the output, and finish with a summary or practical challenge when appropriate. Teach database connections, cursors and SQL execution step by step; do not assume that a file exists with complete lesson material just because its path is listed.

See the [Python + SQLite reference](../Python-Sqlite/PYTHON_SQLITE_REFERENCE.md) for reference material.

## Teaching Preferences

- Teach one concept at a time and prioritize understanding over memorization.
- Explain why a concept or command is useful before introducing it.
- Use practical examples and connect them to real applications.
- When guiding terminal work, give one manageable step at a time and wait for the learner's output before continuing.
- Avoid unnecessary code dumps or moving ahead before the current step is understood.

## Progress and Roadmap Sources

These documents are the sources of truth for their respective topics:

- [`docs/Sql/Progress/LEARNING_PROGRESS.md`](../Sql/Progress/LEARNING_PROGRESS.md) records learner progress.
- [`docs/Sql/Progress/LESSON_INDEX.md`](../Sql/Progress/LESSON_INDEX.md) records SQL lesson topics, filenames and material availability.
- [`docs/Core/ROADMAP.md`](ROADMAP.md) records the long-term technology roadmap.

Use those documents rather than maintaining duplicate progress, curriculum or roadmap lists here.

## Long-Term Objective

Build the knowledge and confidence to design databases, develop complete web applications, maintain and improve existing applications, understand both frontend and backend development, and deploy useful real-world projects.