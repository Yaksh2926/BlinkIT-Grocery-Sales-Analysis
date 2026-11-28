# BlinkIT Power BI build files

These files prepare the approved data model and provide the measures and page specification for a Power BI Desktop report. The source Excel workbook is read only and is not modified.

## Apply the data preparation

1. In Power BI Desktop, choose **Get data → Blank query → Advanced Editor**.
2. Paste the contents of `BlinkIT_Cleaned_Data.pq` into the editor and name the query `BlinkIT Grocery Data`.
3. If the workbook is moved, change the path in the `File.Contents(...)` line to the new workbook location.
4. Confirm the preview contains 8,523 rows and 12 fields, then **Close & Apply**.
5. Add the five measures from `BlinkIT_Measures.dax` with **Modeling → New measure**. Add them one at a time; each formula is explicit so it can be validated and reused across visuals.
6. Import `BlinkIT_Theme.json` from **View → Themes → Browse for themes** before arranging the visuals.

## Data preparation and quality

- The source sheet is `BlinkIT Grocery Data`.
- Set the eight label/identifier columns to text, establishment year to whole number, and visibility, weight, sales, and rating to decimal number.
- Standardize `LF` and `low fat` to `Low Fat`, and `reg` to `Regular` in `Item Fat Content`.
- Fill `Item Weight` with the median for the matching `Item Identifier`; where that is unavailable, use the overall nonblank weight median. Four rows need the overall fallback because their item identifier has no observed weight.
- Keep all rows. The workbook has 0 exact duplicate rows and no blanks outside `Item Weight`. Do not remove outliers; none are removed by this query.
- The approved cleaning rules are documented in `Notebooks/BlinkIT_Sales_Analysis.ipynb` and `README.md`.

## Measure validation against the project’s cleaned CSV

The checked `Output/Cleaned_BlinkIT_Data.csv` has 8,523 rows, no remaining blanks, and no exact duplicates. Recalculation from its source rows gives:

| Measure | Expected result |
|---|---:|
| Total Sales | 1,201,681.49 |
| Average Sales per Record | 140.99 |
| Unique Products | 1,559 |
| Outlet Count | 10 |
| Average Rating | 3.97 / 5 |

Sales are shown in dataset units; the source does not specify a currency. Average sales is per product–outlet row. It is not an average per unique product, order, or customer.

## Preview

![BlinkIT Power BI Dashboard](../screenshots/dashboard.png)

Full 4-page PDF export: [`screenshots/dashboard.pdf`](../screenshots/dashboard.pdf)

## Report pages and visuals (`BlinkIT_Grocery_Sales_Analysis.pbix`)

The report is split across four spacious 16:9 (`1920 × 1080`) pages with a light neutral background (`#F7F7F5`), `BlinkIT_Theme.json` registered as the custom theme, a BlinkIT-yellow header (`#F8CB46`), green KPI values (`#0C831F`), white rounded visual cards, and generous spacing.

### Page 1 — Executive Overview
- **Header & Slicers**: BlinkIT branding bar, **Grocery Sales Dashboard** title card, and three dropdown slicers (`Outlet Type`, `Outlet Location Type`, and `Item Fat Content`).
- **Top KPI Row**: Five cards (`Total Sales` formatted `#,##0.00`, `Average Sales per Record` formatted `#,##0.00`, `Unique Products` formatted `#,##0`, `Outlet Count` formatted `#,##0`, and `Average Rating` formatted `0.00`).
- **Core Visuals**: **Sales by Outlet Type** and **Sales by Location Tier** (large side-by-side column charts, sorted descending by `Total Sales`).
- **Scope Note**: States that sales are in dataset units, average sales is per product–outlet record, and no date, currency, cost, margin, or profit field is provided.

### Page 2 — Category & Product Analysis
- **Slicers**: `Outlet Type`, `Outlet Location Type`, and `Item Fat Content`.
- **Visuals**: **Sales by Item Type** (full-height horizontal bar chart across all 16 categories), **Top 10 Products by Total Sales** (horizontal bar chart with a Top 10 filter on `Item Identifier` by `Total Sales`), and **Sales by Fat Content** (donut chart).

### Page 3 — Outlet Performance
- **Slicers**: `Outlet Type`, `Outlet Location Type`, and `Outlet Size`.
- **Visuals**: **Outlet Sales Ranking** (horizontal bar chart across all 10 outlets), **Sales by Outlet Size** (column chart), **Sales by Outlet Establishment Year** (column chart sorted chronologically), and a full-width **Outlet Performance Scorecard** table sorted by `Total Sales`.

### Page 4 — Key Takeaways & Notes
- **Insight Cards**: **Leading Product Categories**, **Outlet Format & Location Tier**, and **Individual Outlet Leaders**.
- **Reference Panels**: **Data Preparation & Model Quality** and **Interpretation Notes & Scope Boundaries**.

## Opening and refreshing in Power BI Desktop

Open `PowerBI/BlinkIT_Grocery_Sales_Analysis.pbix` directly in Power BI Desktop. The data model (`BlinkIT Grocery Data`, 8,523 rows, 12 columns) and all five DAX measures are already embedded. If the source workbook `Dataset/BlinkIT Grocery Data (1).xlsx` moves, update the `File.Contents(...)` path in Power Query before refreshing.
