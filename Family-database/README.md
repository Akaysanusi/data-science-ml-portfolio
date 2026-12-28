# Family Database (PostgreSQL)

A small relational database that stores family records and calculates ages live.

## Features
- Current age down to seconds, which stops at the date of death
- Lifetime totals in years, months, weeks, days, hours, minutes and seconds
- Next birthday, days remaining and the age being reached
- Parent links using self-referencing foreign keys
- `CHECK` constraints for relationship, gender, marital status and death date

## Run it
You need PostgreSQL and `psql`. From the project folder:

```bash
psql -U postgres -f setup.sql
psql -U postgres -d family_db
```

Then:

```sql
\x on
SELECT * FROM family_ages;
```

## Files
| File | Purpose |
|---|---|
| `setup.sql` | Creates the database and runs the other scripts |
| `01_schema.sql` | Table and constraints |
| `02_sample_data.sql` | Made-up sample records |
| `03_views.sql` | The `family_ages` view |

## Design notes
Ages are not stored because they would go out of date. A view calculates them from the date of birth on each query, using the `Africa/Lagos` time zone.

## Limitations
- A date of death has no time, so ages at death are counted in whole days.
- Each person can link to one father and one mother, who must be entered first.

## Privacy
All data in this repository is fictional. Real records belong in a `private/` folder, which Git ignores.
