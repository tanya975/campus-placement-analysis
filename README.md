# Campus Placement Analysis

Exploratory analysis of campus placement outcomes for 215 students, using Python (pandas, matplotlib) in a Jupyter notebook, with the same analysis reproduced in SQL (PostgreSQL).

## Questions answered
1. What share of students were placed?
2. Does placement rate differ by gender, and is it explained by work experience?
3. Do placed students have higher marks?
4. Does work experience improve placement chances?
5. What do salaries look like for placed students?

## Key findings
- **Overall placement rate:** 68.8% (148 of 215 students).
- **Work experience:** students with work experience were placed 86.5% of the time vs 59.6% without.
- **Marks:** placed students scored higher on every measure. The largest gaps were in 10th grade marks (14.2 points) and 12th grade marks (11.5 points); MBA marks differed by only 1.0 point.
- **Gender:** male students were placed at 71.9% vs 63.2% for female students. About 6.5 points of the gap remains within each work-experience group, so work experience explains only part of it. The female group is smaller (76 vs 139).
- **Salary:** median 265,000 vs mean 288,655. The distribution is right-skewed (maximum 940,000), so the median is the better summary.

## Limitations
Small dataset from a single campus. These are associations, not causes. Salary units are not stated in the source data.

## Data
Kaggle: "Factors Affecting Campus Placement" (benroshan). To rerun the analysis, download `Placement_Data_Full_Class.csv` from Kaggle and place it in the same folder as the notebook.

## Files
| File | Description |
|---|---|
| `campus_placement_analysis.ipynb` | Python analysis with charts and findings |
| `placement_analysis.sql` | PostgreSQL version of the same analysis |

## SQL version
`placement_analysis.sql` reproduces the analysis in PostgreSQL using `CASE WHEN` with `GROUP BY` for placement rates, `PERCENTILE_CONT` for median salary, and a window function (`RANK`) for top salaries per specialisation. Results were cross-checked against the pandas output.

To run it, create a database, run the `CREATE TABLE` statement at the top of the file, import the CSV into the `placement` table, then run the queries one at a time.

## Run the notebook
```
pip install pandas matplotlib notebook
jupyter notebook
```
