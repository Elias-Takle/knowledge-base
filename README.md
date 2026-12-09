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
(Coming in Task 2: ERD)

## Running the SQL files
(Coming in Tasks 3-5)

## Index Analysis
(Coming in Task 6)

## Running the Python script
(Coming in Task 7)