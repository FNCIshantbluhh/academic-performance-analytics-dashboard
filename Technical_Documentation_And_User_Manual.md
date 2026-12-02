# Academic Performance Analytics Dashboard Technical Guide

Sanjivani University | Ishant gite (2126UMLM1079)

## Purpose

This project analyzes student-subject records to summarize marks and attendance, show grade distribution, compare subjects and semesters, and flag records for academic follow-up. The included CSV is a small simulated example dataset for demonstrating the workflow.

## Dataset

`student_dataset.csv` has one row per student-subject record. Its columns are `roll_no`, `name`, `department`, `semester`, `subject`, `marks`, and `attendance`. Blank numeric fields are intentionally included to demonstrate cleaning. `cleaned_dataset.csv` retains these fields and adds `grade` and `support_needed`.

## Analysis Method

Pandas checks the required columns, removes rows without usable identity/group fields, converts marks and attendance to numbers, replaces missing marks with the subject mean (then the overall mean), and replaces missing attendance with the overall mean. Values are constrained to 0-100. The script assigns letter grades and flags records below 60 marks or below 75% attendance.

NumPy calculates mean, median, minimum, maximum, standard deviation, and average attendance from the cleaned numeric columns. Pandas groups records by subject, semester, and grade for the dashboard and reports. The standard deviation uses NumPy's population default (`ddof=0`).

## Installation and Run

Install Python 3.9 or newer. In a terminal opened in this folder, install the listed packages and start the dashboard:

```bash
pip install -r requirements.txt
python analytics_dashboard.py
```

The dashboard menu displays and saves a summary, generates charts, prints cleaned rows, reloads the source CSV, or exits. Summary and cleaning work without chart packages; choosing chart generation gives an installation instruction if Matplotlib or Seaborn is missing.

## Outputs

- `cleaned_dataset.csv`: cleaned records with grade and support flag.
- `dashboard_summary.txt`: class-level metrics and grade counts.
- `dashboard_overview.png`: subject averages, grade pie chart, marks histogram, and semester box plot.
- `performance_charts.png`: grade count plot and marks heatmap.
- `semester_trend.png`: semester-wise marks and attendance line chart.
- `NumPy_Analysis_Notebook.ipynb` and `Pandas_Analysis_Notebook.ipynb`: separate examples for numerical summaries and grouped analysis.

## Verification

The summary values can be checked against `cleaned_dataset.csv`: recalculate the marks mean, median, minimum, maximum, standard deviation, and attendance mean from the corresponding columns. Subject and semester averages should match the grouped notebook results. The support list should contain every row with marks below 60 or attendance below 75%.

## Future Enhancements

Add more semesters and subjects, connect a validated institutional data source, support configurable grading bands, and build a web interface with role-based access.
