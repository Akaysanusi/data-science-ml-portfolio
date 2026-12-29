# Hospital Project - PostgreSQL Analysis

A PostgreSQL project for storing hospital patient records and analyzing diagnoses, treatments, visits, department revenue, patient spending, and age groups.

## Project File

- `Hospital_Project.pgsql` - Creates the database tables, inserts sample data, and runs analytical queries.

## Database Tables

| Table | Description |
|---|---|
| `patients` | Patient ID, code, age, sex, and state |
| `visits` | Visit date, diagnosis, department, and blood pressure |
| `treatments` | Treatment name and treatment cost |

The tables use the following relationships:

```text
patients -> visits -> treatments
```

## Requirements

- PostgreSQL
- A SQL client such as pgAdmin, DBeaver, or `psql`

## Setup

1. Create or select a PostgreSQL database.
2. Open `Hospital_Project.pgsql` in your SQL client.
3. Run the complete script.

Using `psql`:

```bash
psql -U postgres -d your_database_name -f Hospital_Project.pgsql
```

Replace `postgres` with your PostgreSQL username and `your_database_name` with the target database.

## Included Analysis

The script includes queries for:

- Patient visits and treatments
- Total cases by diagnosis
- Average treatment cost by diagnosis
- Patients who have visited more than once
- Patient visits by age group
- Total treatments and treatment costs
- Revenue and average cost by department
- Monthly visit totals
- Malaria cases by state
- A `patient_summary` view
- Spending totals and spending ranks
- Running treatment totals
- Percentage of cases by diagnosis

## Notes

Running the script in a database that already contains tables named `patients`, `visits`, or `treatments` may cause conflicts. Create a separate database or remove existing objects with the same names before running it.
