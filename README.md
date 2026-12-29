# Data Science & Machine Learning Portfolio

I'm a Statistics graduate working with Python, PostgreSQL and Machine Learning. This repository collects my data analysis and database projects.

## Projects

| Project | What it shows | Tools |
|---|---|---|
| [Departure Delay Analysis](departures_delay_analysis.ipynb) | Data cleaning, exploration, visualisation and a chi-square test | Python, pandas, Matplotlib |
| [Hospital Project](Hospital-Project/) | Joins, aggregations, views, CTEs and window functions | PostgreSQL |
| [Family Database](Family-database/) | Schema design, constraints, self-referencing keys and live age calculations | PostgreSQL |

## Departure Delay Analysis

**Question:** When are departures most likely to be late?

I analysed 5,000 departures, counting a departure as late if it left more than 15 minutes after schedule.

**Key findings**

- 19.8% of departures were late.
- Evening departures (5 pm onwards) were late 26.9% of the time, compared with 18.4% in the afternoon and 13.8% in the morning.
- A chi-square test showed a significant association between time of day and lateness (χ² = 100.14, df = 2, p < 0.001).
- The median delay was -1 minute, but a few very long delays (up to 3,221 minutes) raised the mean to 11.5 minutes.

## Hospital Project

Stores sample patient, visit and treatment records, then analyses diagnoses, treatment costs, department revenue, patient spending and age groups.

## Family Database

Stores family records and calculates each person's current age, lifetime totals and next birthday. All data in it is fictional.

## Running the Projects

Clone the repository:

```bash
git clone https://github.com/Akaysanusi/data-science-ml-portfolio.git
cd data-science-ml-portfolio
```

- **SQL projects:** each folder has its own README with setup steps.
- **Notebook:** you can read it, with its outputs, directly on GitHub. To rerun it, install `pandas`, `matplotlib` and `jupyter`, and place `flights.csv` beside the notebook. The data file is not included in this repository.
