# HR Analytics Power BI Dashboard

Interactive **HR Analytics Dashboard** built as a source-control-friendly **Power BI Project (`.pbip`)** alongside an offline/GitHub Pages interactive HTML preview based on a 1,480-row HR dataset.

## Repository Structure

```text
HRAnalyticsPowerBIDashboard/
├── HR_Analytics_Dashboard.pbip              # Power BI Project entry point
├── HR_Analytics_Dashboard.SemanticModel/    # Semantic model (TMSL model.bim, DAX, M query + parameter)
├── HR_Analytics_Dashboard.Report/           # PBIR report definition (16 visuals + custom theme)
├── data/
│   └── HR_Analytics.csv                     # Source HR dataset (1,480 rows, 37 columns)
├── dax/
│   └── HR_Analytics_Measures.dax            # Standalone DAX measure definitions
├── power_query/
│   └── HR_Analytics_Transform.pq            # Standalone Power Query M script
├── theme/
│   └── HR_Analytics_Theme.json              # Standalone Power BI theme JSON
├── preview/
│   └── HR_Analytics_Dashboard_Preview.html  # Self-contained interactive HTML preview
├── docs/
│   └── index.html                           # GitHub Pages entry point (mirrors preview)
├── .gitignore
├── LICENSE
└── README.md
```

## Key Metrics (Full Dataset: 1,480 Rows)

| Metric | Value | DAX Measure |
| --- | --- | --- |
| Total Employees | `1,480` (`1,464` unique `EmpID`s) | `COUNTROWS('HR_Analytics')` |
| Active Employees | `1,239` | `[Total Employees] - [Attrition Count]` |
| Attrition Count | `241` | `CALCULATE(COUNTROWS('HR_Analytics'), 'HR_Analytics'[Attrition] = "Yes")` |
| Attrition Rate % | `16.3%` (`16.28%`) | `DIVIDE([Attrition Count], [Total Employees], 0)` |
| Average Age | `36.94` | `AVERAGE('HR_Analytics'[Age])` |
| Avg Experience | `7.01` | `AVERAGE('HR_Analytics'[YearsatCompany])` |

## Dashboard Visuals

1. **Header & `AgeGroup` Tile Slicer**: `HR ANALYTICS DASHBOARD` with horizontal `AgeGroup` tiles (`18-25`, `26-35`, `36-45`, `46-55`, `55+`)
2. **6 KPI Cards**: Total Employees, Active Employees, Attrition Count, Attrition Rate %, Average Age, Avg Experience
3. **Left Sidebar `Department` Slicer**: Vertical tile buttons for `Administration`, `Finance`, `Human Resources`, `IT`, `Marketing`, `Operations`, `Sales`
4. **Attrition by Department** (Donut Chart)
5. **Attrition by Salary Slab** (Clustered Bar Chart — `SalarySlab` × `Attrition`)
6. **Attrition by Job Role & Job satisfaction** (Matrix — `JobRole` × `JobSatisfaction` 1–4)
7. **Age Group Distribution** (Clustered Column Chart)
8. **Attrition By Gender** (Pie Chart)
9. **Attrition Trend By Experience** (Area Chart — `TotalExperience(Years)`)
10. **Department-Wise Employee Count** (Funnel Chart)

## Opening in Power BI Desktop

1. Clone or download this repository.
2. Open `HR_Analytics_Dashboard.pbip` in **Power BI Desktop**.
3. Point the `CsvFilePath` parameter to your local copy of `data/HR_Analytics.csv`:
   - Go to **Home → Transform data → Edit parameters**
   - Set `CsvFilePath` to your local absolute path (e.g., `C:\path\to\HRAnalyticsPowerBIDashboard\data\HR_Analytics.csv`)
4. Click **Refresh** to load the data into the semantic model.

## Live Preview via GitHub Pages

After uploading to GitHub:
1. Open your repository **Settings → Pages**.
2. Under **Build and deployment → Source**, choose **Deploy from a branch**.
3. Select branch **`main`** and folder **`/docs`**, then click **Save**.
4. GitHub Pages will publish the interactive dashboard at `https://<username>.github.io/<repo-name>/`.

## Data Notes

- `HR_Analytics.csv` preserves the exact source records (`1,480` rows, `1,464` unique `EmpID`s with 16 repeated `EmpID` entries).
- Power Query normalizes `TravelRarely` → `Travel_Rarely` and adds `AgeGroupSort` and `SalarySlabSort` helper columns.
- To deduplicate by `EmpID`, uncomment the `Table.Distinct` step documented in `power_query/HR_Analytics_Transform.pq`.
