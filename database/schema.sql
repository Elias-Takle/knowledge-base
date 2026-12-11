-- =====================================================
-- Knowledge Base / Support Docs API
-- schema.sql : creates all tables
-- Run on database: knowledge_base
-- =====================================================

-- Drop old tables first so this file can be re-run safely.
-- Order matters: children first, parents last.
DROP TABLE IF EXISTS document_tags CASCADE;
DROP TABLE IF EXISTS documents     CASCADE;
DROP TABLE IF EXISTS tags          CASCADE;
DROP TABLE IF EXISTS categories    CASCADE;
DROP TABLE IF EXISTS users         CASCADE;

-- -----------------------------------------------------
-- 1. users
-- -----------------------------------------------------
CREATE TABLE users (
    id            INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    username      VARCHAR(50)  NOT NULL UNIQUE,
    email         VARCHAR(255) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role          VARCHAR(20)  NOT NULL DEFAULT 'viewer',
    created_at    TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_users_role
        CHECK (role IN ('admin', 'editor', 'viewer')),
    CONSTRAINT chk_users_username_length
        CHECK (char_length(username) >= 3),
    CONSTRAINT chk_users_email_format
        CHECK (email LIKE '%_@_%._%')
);

-- -----------------------------------------------------
-- 2. categories
-- -----------------------------------------------------
CREATE TABLE categories (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name        VARCHAR(100) NOT NULL UNIQUE,
    description TEXT,
    created_at  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT chk_categories_name_not_blank
        CHECK (char_length(trim(name)) > 0)
);

-- -----------------------------------------------------
-- 3. tags
-- -----------------------------------------------------
CREATE TABLE tags (
    id   INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    name VARCHAR(50) NOT NULL UNIQUE,

    CONSTRAINT chk_tags_name_not_blank
        CHECK (char_length(trim(name)) > 0)
);

-- -----------------------------------------------------
-- 4. documents
-- -----------------------------------------------------
CREATE TABLE documents (
    id          INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
    title       VARCHAR(200) NOT NULL,
    content     TEXT         NOT NULL,
    status      VARCHAR(20)  NOT NULL DEFAULT 'draft',
    author_id   INTEGER      NOT NULL,
    category_id INTEGER      NOT NULL,
    created_at  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at  TIMESTAMP    NOT NULL DEFAULT CURRENT_TIMESTAMP,

    CONSTRAINT fk_documents_author
        FOREIGN KEY (author_id) REFERENCES users (id)
        ON DELETE RESTRICT,
    CONSTRAINT fk_documents_category
        FOREIGN KEY (category_id) REFERENCES categories (id)
        ON DELETE RESTRICT,

    CONSTRAINT chk_documents_status
        CHECK (status IN ('draft', 'published', 'archived')),
    CONSTRAINT chk_documents_title_not_blank
        CHECK (char_length(trim(title)) > 0),
    CONSTRAINT chk_documents_dates
        CHECK (updated_at >= created_at)
);

-- -----------------------------------------------------
-- 5. document_tags (join table: documents <-> tags)
-- -----------------------------------------------------
CREATE TABLE document_tags (
    document_id INTEGER NOT NULL,
    tag_id      INTEGER NOT NULL,

    CONSTRAINT pk_document_tags
        PRIMARY KEY (document_id, tag_id),
    CONSTRAINT fk_document_tags_document
        FOREIGN KEY (document_id) REFERENCES documents (id)
        ON DELETE CASCADE,
    CONSTRAINT fk_document_tags_tag
        FOREIGN KEY (tag_id) REFERENCES tags (id)
        ON DELETE CASCADE
);