-- Run from this folder:  psql -U postgres -f setup.sql
\set ON_ERROR_STOP on
CREATE DATABASE family_db;
\c family_db
\i 01_schema.sql
\i 02_sample_data.sql
\i 03_views.sql
