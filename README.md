# Knowledge Base / Support Docs API

## Project Overview
A PostgreSQL database for a knowledge base: users write documents,
documents belong to categories, and documents can have many tags.
Week 1 covers schema design and raw SQL. Later weeks add Django and a REST API.

## Requirements
- Python 3.10+
- PostgreSQL 14+
- Git

## Setup
1. Clone the repo:
   git clone https://github.com/YOUR-USERNAME/knowledge-base.git
   cd knowledge-base
2. Create and activate a virtual environment:
   python -m venv .venv
   source .venv/bin/activate        (Windows: .venv\Scripts\activate)
3. Install packages:
   pip install -r requirements.txt
4. Create the database:
   psql -U postgres -c "CREATE DATABASE knowledge_base;"
5. Copy the env file and add your password:
   cp .env.example .env
## Database Design

### ERD
![ERD](docs/erd.png)

### Tables
| Table | Purpose |
|---|---|
| users | People who write documents |
| categories | Groups that organize documents |
| documents | The knowledge base articles |
| tags | Labels for documents |
| document_tags | Join table linking documents and tags (many-to-many) |

### Relationships
- One user creates many documents (1:N)
- One category contains many documents (1:N)
- One document has many tags, and one tag belongs to many documents (M:N, through `document_tags`)

### Design decisions
- The database follows 3NF: each fact is stored once. Documents store `author_id` and `category_id` instead of copying names.
- `document_tags` uses a composite primary key (document_id, tag_id) so the same tag can't be added to a document twice.
- Passwords are stored as hashes, never as plain text.
## Running the SQL files

Run all commands from the project root, with PostgreSQL running.

### 1. Create the tables
```bash
psql -U postgres -d knowledge_base -f database/schema.sql
```

This drops and recreates all 5 tables, so it is safe to re-run.

### Schema summary
| Table | Key constraints |
|---|---|
| users | UNIQUE username and email; CHECK on role, username length, email format |
| categories | UNIQUE name; CHECK name is not blank |
| tags | UNIQUE name; CHECK name is not blank |
| documents | FK to users and categories (ON DELETE RESTRICT); CHECK on status, title, and dates |
| document_tags | Composite PK (document_id, tag_id); FKs with ON DELETE CASCADE |
### 2. Insert sample data
```bash
psql -U postgres -d knowledge_base -f database/seed.sql
```

This empties the tables and inserts realistic sample data. It is safe to re-run.

| Table | Rows |
|---|---|
| users | 5 (1 admin, 3 editors, 1 viewer) |
| categories | 5 |
| tags | 10 |
| documents | 20 (15 published, 3 draft, 1 archived) |
| document_tags | 47 |

Run schema.sql first, then seed.sql.

(queries.sql instructions are coming in Task 5)
















## Index Analysis
(Coming in Task 6)

## Running the Python script
(Coming in Task 7)