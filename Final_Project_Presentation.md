# Academic Performance Analytics Dashboard Presentation

Sanjivani University | Ishant gite (2126UMLM1079)

## Slide 1 — Academic Performance Analytics Dashboard

Student Record and Academic Management System

## Slide 2 — Project Goal

- Analyze student marks, attendance, subjects, grades, and semesters.
- Clean the dataset before calculating results.
- Present useful academic summaries and visualizations.

## Slide 3 — Dataset and Cleaning

- 8 student-subject records across 3 subjects and 2 semesters.
- Missing marks are filled with the subject mean; missing attendance uses the overall mean.
- Marks and attendance are limited to the 0–100 range.
- The cleaned records include a grade and support-needed flag.

## Slide 4 — Class Results

- Mean marks: 80.12; median: 84.00; standard deviation: 12.98.
- Highest mark: 95.00; average attendance: 84.71%.
- Grade counts: A+ 2, A 3, B 1, C 1, D 1.

## Slide 5 — Students for Follow-up

- Support is flagged when marks are below 60 or attendance is below 75%.
- The sample records flag Rohan (64 marks, 72% attendance) and Meera (55 marks, 68% attendance).
- The dashboard lists the records so an instructor can review them.

## Slide 6 — Charts and Analysis

- Subject averages, grade distribution, marks histogram, and semester box plot.
- Grade count and student-by-subject marks heatmap.
- Semester marks and attendance trend.

## Slide 7 — Project Workflow

- Pandas loads, cleans, groups, and exports the dataset.
- NumPy calculates class statistics.
- Matplotlib and Seaborn create charts; the program writes a text summary.
- Run `python analytics_dashboard.py` and use the menu to inspect the results.
