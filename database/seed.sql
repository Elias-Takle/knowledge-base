-- =====================================================
-- Knowledge Base / Support Docs API
-- seed.sql : inserts realistic sample data
-- Run AFTER schema.sql
-- =====================================================

-- Empty all tables and restart id counters, so this file can be re-run.
TRUNCATE TABLE document_tags, documents, tags, categories, users
    RESTART IDENTITY CASCADE;

-- -----------------------------------------------------
-- 1. users (ids 1-5)
-- Passwords are fake placeholder hashes, not real ones.
-- -----------------------------------------------------
INSERT INTO users (username, email, password_hash, role) VALUES
    ('amina_admin', 'amina@akiba.dev', 'pbkdf2_sha256$fakehash$a1b2c3', 'admin'),
    ('david_editor', 'david@akiba.dev', 'pbkdf2_sha256$fakehash$d4e5f6', 'editor'),
    ('sara_editor', 'sara@akiba.dev', 'pbkdf2_sha256$fakehash$g7h8i9', 'editor'),
    ('kofi_editor', 'kofi@akiba.dev', 'pbkdf2_sha256$fakehash$j1k2l3', 'editor'),
    ('lina_viewer', 'lina@akiba.dev', 'pbkdf2_sha256$fakehash$m4n5o6', 'viewer');

-- -----------------------------------------------------
-- 2. categories (ids 1-5)
-- -----------------------------------------------------
INSERT INTO categories (name, description) VALUES
    ('Python Programming', 'Core Python language guides and techniques.'),
    ('Django Development', 'Building web applications with the Django framework.'),
    ('PostgreSQL', 'Database design, SQL, and performance tuning.'),
    ('API Development', 'Designing, securing, and documenting REST APIs.'),
    ('Software Engineering', 'Testing, version control, and team practices.');

-- -----------------------------------------------------
-- 3. tags (ids 1-10)
-- -----------------------------------------------------
INSERT INTO tags (name) VALUES
    ('beginner'),         -- 1
    ('advanced'),         -- 2
    ('tutorial'),         -- 3
    ('sql'),              -- 4
    ('api'),              -- 5
    ('authentication'),   -- 6
    ('testing'),          -- 7
    ('best-practices'),   -- 8
    ('performance'),      -- 9
    ('security');         -- 10

-- -----------------------------------------------------
-- 4. documents (ids 1-20)
-- Columns: title, content, status, author_id, category_id,
--          created_at, updated_at
-- -----------------------------------------------------
INSERT INTO documents
    (title, content, status, author_id, category_id, created_at, updated_at)
VALUES
-- Python Programming (category 1)
('Getting Started with Python Virtual Environments',
 'A virtual environment keeps each project''s packages separate. Create one with python -m venv .venv and activate it before installing anything.',
 'published', 1, 1, '2026-01-05 09:00:00', '2026-01-06 10:30:00'),
('Python List Comprehensions Explained',
 'List comprehensions build a new list in a single readable line. They replace many simple for loops.',
 'published', 1, 1, '2026-01-08 11:15:00', '2026-01-08 11:15:00'),
('Handling Exceptions in Python',
 'Use try and except to handle errors without crashing. Catch specific exceptions and always clean up with finally.',
 'published', 2, 1, '2026-01-12 14:00:00', '2026-01-15 09:45:00'),
('Writing Clean Python Functions',
 'Keep functions short, give them clear names, and make each one do a single job.',
 'draft', 3, 1, '2026-01-20 16:20:00', '2026-01-20 16:20:00'),

-- Django Development (category 2)
('Django Project Structure Explained',
 'A Django project contains apps, settings, and URL configuration. Each app handles one feature of the system.',
 'published', 1, 2, '2026-01-25 08:30:00', '2026-01-27 12:00:00'),
('Building Models in Django',
 'Models describe your database tables as Python classes. Run makemigrations and migrate to apply changes.',
 'published', 2, 2, '2026-02-01 10:00:00', '2026-02-02 10:00:00'),
('Django ORM Query Basics',
 'The ORM lets you filter, order, and count rows without writing raw SQL. Use select_related to avoid extra queries.',
 'published', 2, 2, '2026-02-05 13:40:00', '2026-02-09 15:10:00'),
('Django Admin Customization',
 'Register models and customize list_display and search_fields to make the admin site useful for editors.',
 'draft', 4, 2, '2026-02-10 09:10:00', '2026-02-10 09:10:00'),

-- PostgreSQL (category 3)
('PostgreSQL Indexes Explained',
 'An index lets PostgreSQL find rows without scanning the whole table. B-tree is the default type and fits most queries.',
 'published', 1, 3, '2026-02-14 11:00:00', '2026-02-16 11:30:00'),
('Reading EXPLAIN Output',
 'EXPLAIN shows how PostgreSQL plans to run a query. Look for Seq Scan versus Index Scan and compare the estimated costs.',
 'published', 1, 3, '2026-02-18 15:00:00', '2026-02-18 15:00:00'),
('Database Normalization and 3NF',
 'Third Normal Form removes repeated data. Every non-key column should depend on the key, the whole key, and nothing but the key.',
 'published', 3, 3, '2026-02-22 10:20:00', '2026-02-25 14:00:00'),
('Writing Safe SQL with Parameters',
 'Never build SQL by joining strings with user input. Use parameterized queries so the database treats input as data only.',
 'published', 2, 3, '2026-03-01 09:00:00', '2026-03-02 09:30:00'),

-- API Development (category 4)
('REST API Design Basics',
 'Use nouns for resources, HTTP verbs for actions, and meaningful status codes. Keep URLs predictable.',
 'published', 1, 4, '2026-03-05 10:00:00', '2026-03-05 10:00:00'),
('API Authentication with Tokens',
 'Token authentication lets clients prove who they are on every request. Send the token in the Authorization header over HTTPS.',
 'published', 3, 4, '2026-03-09 12:30:00', '2026-03-12 16:00:00'),
('Handling Pagination in APIs',
 'Large lists should be returned in pages. Limit and offset are simple, while cursor pagination scales better.',
 'draft', 4, 4, '2026-03-15 14:45:00', '2026-03-15 14:45:00'),
('API Error Response Standards',
 'Return a consistent JSON error body with a code and a message. This older guide is replaced by the new standard.',
 'archived', 2, 4, '2025-11-20 09:00:00', '2026-03-18 09:00:00'),

-- Software Engineering (category 5)
('Writing Unit Tests with pytest',
 'pytest finds functions that start with test and runs them. Use fixtures to share setup code between tests.',
 'published', 3, 5, '2026-03-22 11:00:00', '2026-03-24 11:00:00'),
('Git Branching Workflow',
 'Create a branch for every task, commit small changes, and open a pull request for review before merging.',
 'published', 4, 5, '2026-03-28 13:00:00', '2026-03-28 13:00:00'),
('Code Review Best Practices',
 'Review for correctness and clarity, not style alone. Be kind, be specific, and explain the reason behind each suggestion.',
 'published', 1, 5, '2026-04-02 10:30:00', '2026-04-03 10:30:00'),

-- Authentication / security guide (category 4)
('Password Hashing Best Practices',
 'Never store plain text passwords. Use a slow, salted hashing algorithm such as bcrypt, argon2, or PBKDF2.',
 'published', 2, 4, '2026-04-08 09:15:00', '2026-04-09 09:15:00');

-- -----------------------------------------------------
-- 5. document_tags (document_id, tag_id)
-- -----------------------------------------------------
INSERT INTO document_tags (document_id, tag_id) VALUES
    (1, 1),  (1, 3),
    (2, 1),  (2, 3),
    (3, 3),  (3, 8),
    (4, 8),  (4, 1),
    (5, 1),  (5, 3),
    (6, 3),  (6, 4),
    (7, 4),  (7, 3),  (7, 9),
    (8, 2),  (8, 3),
    (9, 4),  (9, 9),  (9, 2),
    (10, 4), (10, 9), (10, 2),
    (11, 4), (11, 8),
    (12, 4), (12, 10), (12, 8),
    (13, 5), (13, 1), (13, 8),
    (14, 5), (14, 6), (14, 10),
    (15, 5), (15, 9),
    (16, 5), (16, 8),
    (17, 7), (17, 3), (17, 8),
    (18, 8), (18, 3),
    (19, 8),
    (20, 6), (20, 10), (20, 8);