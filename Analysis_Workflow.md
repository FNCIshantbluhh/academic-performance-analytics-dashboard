# Academic Analytics Workflow

Sanjivani University | Ishant gite (2126UMLM1079)

## Algorithms

1. Read the raw CSV into a Pandas DataFrame and inspect its columns and missing values.
2. Convert marks and attendance to numbers; replace invalid or missing values using subject means (marks) and the overall mean (attendance), then constrain values to 0–100.
3. Calculate grades and support flags; export the cleaned dataset.
4. Use NumPy to calculate mean, median, minimum, maximum, standard deviation, and attendance mean.
5. Group the cleaned rows by subject and semester; identify the highest-scoring record, grade counts, and records needing support.
6. Plot subject averages, grade distribution, marks histogram, semester box plot, grade counts, a marks heatmap, and semester trends; save the charts.
7. Write the dashboard summary and review the values against the cleaned dataset.

## Pseudocode

```text
LOAD student_dataset.csv
CONVERT marks and attendance to numeric values
IMPUTE missing marks with subject mean, then overall mean
IMPUTE missing attendance with overall mean
CLIP marks and attendance to 0..100
ASSIGN grade and support_needed for each row
SAVE cleaned_dataset.csv
COMPUTE NumPy summary statistics
GROUP rows by subject and semester; find top score and grade counts
DISPLAY dashboard and SAVE dashboard_summary.txt
CREATE and SAVE all requested charts
```

## Flowchart

```mermaid
flowchart TD
    A([Start]) --> B[Read student_dataset.csv]
    B --> C[Inspect and clean data]
    C --> D[Calculate grades and support flags]
    D --> E[Save cleaned_dataset.csv]
    E --> F[Compute NumPy and Pandas summaries]
    F --> G[Generate dashboard summary]
    G --> H[Create charts]
    H --> I([Finish])
```
