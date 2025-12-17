# 🎵 Music Library (SQL Project)

## 📌 Project Overview

This project is a relational SQL database designed to model real-world Hip-Hop music data, including artists, songs, featured collaborations, and producers.
It focuses on data normalization, performance optimization, and business-oriented queries, making it suitable for portfolio and interview demonstration.

🛠️ Tech Stack

Database: MySQL

Language: SQL

Tools: MySQL Workbench / MySQL CLI

Version Control: Git & GitHub

🧱 Database Design

The database follows 3rd Normal Form (3NF) and uses junction tables to handle many-to-many relationships.

Entities

Artist

Song

Producer

Junction Tables

song_artist → handles primary and featured artists

song_producer → maps producers to songs

🗂️ Schema Structure
database/
├── schema/
│   ├── create_tables.sql
│   ├── constraints.sql
│   └── indexes.sql
├── seed/
│   └── seed_data.sql
├── views/
│   └── views.sql
├── procedures/
│   └── procedures.sql
└── README.md

🔐 Data Integrity & Constraints

Primary & Foreign Keys for relational consistency

CHECK constraints for:

Song type (SINGLE, ALBUM)

Artist role (primary, featured)

UNIQUE constraints to prevent duplicate mappings

⚡ Performance Optimization

Indexes were added on:

Foreign keys in junction tables

Frequently searched columns (artist.name, song.title)

This significantly improves JOIN and lookup query performance.

👁️ Views

Pre-built views for analytical use cases:

Songs with featured artists

Artist–song–genre relationships

Producer contributions per song

Views simplify complex joins for reporting and analytics.

⚙️ Stored Procedures

Reusable stored procedures were created to:

Fetch songs by artist

Retrieve featured collaborations

Support business-driven queries

This improves code reuse, consistency, and security.

📊 Sample Business Queries

Top collaborating artists

Songs with multiple featured artists

Producers with highest contributions

Artist catalog breakdown (singles vs albums)

🎯 Key Learnings

Relational data modeling (3NF)

Many-to-many relationship handling

Indexing and query optimization

Data integrity using constraints

Writing business-focused SQL queries

🚀 Future Improvements

Add streaming platform analytics

Integrate API-based data ingestion

Migrate schema to PostgreSQL

Add triggers for automated validations

👤 Author

Geetanshu Patil
Aspiring SQL Developer
GitHub: (<https://github.com/GeetanshuPatil?tab=repositories>)

🏁 How to Run

Run create_tables.sql

Run constraints.sql

Run indexes.sql

Run seed_data.sql

Create views and procedures
