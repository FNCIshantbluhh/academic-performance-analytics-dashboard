# Academic Performance Analytics Dashboard

[![CI](https://github.com/FNCIshantbluhh/academic-performance-analytics-dashboard/actions/workflows/ci.yml/badge.svg)](https://github.com/FNCIshantbluhh/academic-performance-analytics-dashboard/actions/workflows/ci.yml)
![Python](https://img.shields.io/badge/python-3.9%2B-blue)
![License](https://img.shields.io/badge/license-MIT-green)

A data analytics project that cleans student records, computes academic statistics with NumPy and Pandas, flags students who may need support, and produces dashboard charts plus a text summary. Built as a Unit 5 mini project.

## Features

- CSV validation: required columns, unusable rows dropped, infinite values treated as missing
- Cleaning: missing marks filled with the subject mean, missing attendance with the overall mean, values clamped to 0-100
- Letter grades and a `support_needed` flag (marks below 60 or attendance below 75%)
- NumPy statistics: mean, median, min, max, standard deviation, average attendance
- Pandas grouping by subject, semester and grade
- Charts with Matplotlib and Seaborn: subject averages, grade pie chart, marks histogram, semester box plot, grade counts, marks heatmap, semester trend lines
- Menu-driven dashboard; summaries work even if the chart libraries are not installed

## Preview

![Dashboard overview](dashboard_overview.png)
![Performance charts](performance_charts.png)
![Semester trend](semester_trend.png)

## Requirements

Python 3.9 or newer, plus NumPy, Pandas, Matplotlib and Seaborn:

```bash
python -m venv .venv
source .venv/bin/activate        # Windows: .venv\Scripts\activate
pip install -r requirements.txt
```

## Run

```bash
python analytics_dashboard.py
```

| Option | Action |
|--------|--------|
| 1 | Show and save the dashboard summary |
| 2 | Generate charts |
| 3 | View cleaned records |
| 4 | Reload the CSV |
| 5 | Exit |

Inputs and outputs live beside the script. The dataset (`student_dataset.csv`) is a small **simulated** sample so results are reproducible.

## Outputs

- `cleaned_dataset.csv` - cleaned records with grade and support flag
- `dashboard_summary.txt` - class-level metrics and grade counts
- `dashboard_overview.png`, `performance_charts.png`, `semester_trend.png` - charts

## Project files

| File | Purpose |
|------|---------|
| `analytics_dashboard.py` | The dashboard |
| `NumPy_Analysis_Notebook.ipynb`, `Pandas_Analysis_Notebook.ipynb` | Separate analysis notebooks |
| `Analysis_Workflow.md` | End-to-end workflow |
| `Data_Cleaning_Report.txt`, `EDA_Report.txt`, `Visualization_Report.txt` | Stage reports |
| `Technical_Documentation_And_User_Manual.md` | Technical guide and manual |
| `Final_Project_Presentation.md` | Presentation outline |
| `Screenshot1-5.png` | Program screenshots |
| `Student_Record_System/` | Companion copy of the Unit 4 OOP student-records app with sample CSVs |
| `REVIEW_NOTES.md` | Review and hardening notes |

## Author

Ishant Gite · PRN 2126UMLM1079 · Sanjivani University (AIML)

## License

Released under the [MIT License](LICENSE).
