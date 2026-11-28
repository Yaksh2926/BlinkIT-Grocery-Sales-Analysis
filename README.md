# BlinkIT Grocery Sales Analysis

**Author:** Yaksh Jindal  
**Tools used:** Power BI Desktop (Power Query M, DAX), Python (Pandas, NumPy, Matplotlib, Seaborn, Plotly), Microsoft Excel  
**Interactive HTML Dashboard:** [Open live dashboard](https://yaksh2926.github.io/BlinkIT-Grocery-Sales-Analysis/)

## 1. Project overview

This project analyzes grocery sales performance across product categories, fat-content segments, and store outlet characteristics for BlinkIT. It combines reproducible Python data preparation and exploratory analysis with a 4-page interactive Power BI dashboard (`PowerBI/BlinkIT_Grocery_Sales_Analysis.pbix`) and a standalone interactive Plotly web dashboard (`Dashboard/index.html`) to help retail managers identify top revenue-driving categories, benchmark store formats, and plan inventory and future data collection.

## 2. Dataset

- **Original dataset (unedited):** `Dataset/BlinkIT Grocery Data (1).xlsx` (sheet: `BlinkIT Grocery Data`)
- **Cleaned dataset (separate copy):** `Output/Cleaned_BlinkIT_Data.csv`
- **Dimensions & grain:** `8,523` rows × `12` columns, where each row represents a single product–outlet record.
- **Fields:** `Item Identifier`, `Item Type`, `Item Fat Content`, `Item Weight`, `Item Visibility`, `Outlet Identifier`, `Outlet Establishment Year`, `Outlet Location Type`, `Outlet Size`, `Outlet Type`, `Sales`, `Rating`.
- **Note on dates & order status:** The source dataset does not include transaction dates, order status (cancelled/returned), cost, margin, Item MRP, or customer-level identifiers.

## 3. Data preparation

- **Checks performed:** Verified schema and data types across all 12 columns; detected `0` exact duplicate rows and `1,463` missing values (`17.17%`) confined solely to `Item Weight`.
- **Standardized labels:** Normalized inconsistent `Item Fat Content` values (`LF` and `low fat` → `Low Fat` with `5,517` records; `reg` → `Regular` with `3,006` records).
- **Missing-value imputation:** Imputed missing `Item Weight` using the median weight for the matching `Item Identifier`, with the overall non-blank median (`12.88` post-imputation mean) applied as fallback on `4` rows where an item had no observed weight. Post-cleaning missing count is `0` across all 12 fields.
- **Outlier & status handling:** Screened numeric fields using the `1.5 × IQR` rule (`144` `Item Visibility` and `1,931` discrete `Rating` flags) and preserved all `8,523` observations rather than dropping valid records. Because no cancelled/returned order status column exists in the workbook, all recorded sales rows are retained as provided.

## 4. KPI definitions

All five KPIs are defined as explicit DAX measures in `PowerBI/BlinkIT_Grocery_Sales_Analysis.pbix` (and `PowerBI/BlinkIT_Measures.dax`) and reconcile directly against `Output/Cleaned_BlinkIT_Data.csv`:

| KPI | DAX Formula | Verified Value |
|---|---|---:|
| **Total Sales** | `SUM('BlinkIT Grocery Data'[Sales])` | `1,201,681.49` |
| **Average Sales per Record** | `AVERAGE('BlinkIT Grocery Data'[Sales])` | `140.99` |
| **Unique Products** | `DISTINCTCOUNT('BlinkIT Grocery Data'[Item Identifier])` | `1,559` |
| **Outlet Count** | `DISTINCTCOUNT('BlinkIT Grocery Data'[Outlet Identifier])` | `10` |
| **Average Rating** | `AVERAGE('BlinkIT Grocery Data'[Rating])` | `3.97 / 5` |

> Sales values are shown in the dataset's native units (no currency is specified in the source workbook). Average sales is calculated per product–outlet record, not per unique product or customer.

## 5. Dashboard preview

![Power BI Executive Overview Dashboard](screenshots/dashboard.png)

- **Full Power BI export (PDF, all 4 pages):** [screenshots/dashboard.pdf](screenshots/dashboard.pdf)
- **Additional page previews:** [Page 2 — Category & Product Analysis](screenshots/page2_category_product.png) · [Page 3 — Outlet Performance](screenshots/page3_outlet_performance.png) · [Page 4 — Key Takeaways & Notes](screenshots/page4_takeaways_notes.png)
- **Power BI working file:** [PowerBI/BlinkIT_Grocery_Sales_Analysis.pbix](PowerBI/BlinkIT_Grocery_Sales_Analysis.pbix)
- **Interactive HTML dashboard:** [Dashboard/index.html](Dashboard/index.html) ([Live GitHub Pages](https://yaksh2926.github.io/BlinkIT-Grocery-Sales-Analysis/))

## 6. Key findings

1. **Top categories drive nearly 30% of sales:** **Fruits and Vegetables** (`178,124.08`, `14.82%` of total) and **Snack Foods** (`175,433.92`, `14.60%`) are the two largest revenue categories, together contributing `29.42%` of total sales, whereas **Seafood** (`9,077.87`, `0.76%`) contributes the least.
2. **Supermarket Type1 dominates store formats:** **Supermarket Type1** accounts for `787,549.89` (`65.54%` of total sales across `5,577` records), ahead of Grocery Store (`151,939.15`, `12.64%`), Supermarket Type2 (`131,477.78`, `10.94%`), and Supermarket Type3 (`130,714.67`, `10.88%`).
3. **Tier 3 cities lead geographic revenue:** **Tier 3** outlets contribute `472,133.03` (`39.29%` of total sales), followed by **Tier 2** (`393,150.65`, `32.72%`) and **Tier 1** (`336,397.81`, `27.99%`). By store footprint, **Medium** outlets lead (`507,895.74`, `42.27%`).
4. **Individual outlet & product leaders:** **OUT035** leads all ten outlets (`133,103.91`, `143.12` avg/record), closely followed by **OUT046** (`132,113.37`) and **OUT013** (`131,809.02`), while **OUT019** records the lowest total (`73,807.58`). Product **FDU12** ranks #1 (`2,371.01` across 9 outlets), whereas **NCC55** ranks lowest (`72.87` across 2 outlets).
5. **Fat content & numeric correlations:** **Low Fat** items generate `776,319.69` (`64.60%`) vs. `425,361.80` (`35.40%`) for **Regular**, though average sales per record are nearly identical (`140.71` vs. `141.50`). Pearson correlations between `Sales` and numeric attributes (`Item Weight` `+0.0260`, `Rating` `+0.0113`, `Outlet Establishment Year` `-0.0007`, `Item Visibility` `-0.0013`) are near zero, showing no strong linear relationship.

## 7. Recommendations

1. **Protect stock availability in flagship categories:** Prioritize replenishment monitoring and shelf/assortment stability for **Fruits and Vegetables** and **Snack Foods** (`29.42%` of total sales combined), validating demand against actual inventory turnover data before adjusting stock depth.
2. **Benchmark Supermarket Type1 and Tier 3 operating practices:** Study inventory breadth, layout, and fulfillment practices at **Supermarket Type1** (`65.54%` of sales) and top-performing Tier 3 / Tier 2 outlets (`OUT035`, `OUT046`, `OUT013`), pairing sales per record with store rent, square footage, and operating cost before expanding or replicating formats.
3. **Audit low-total SKUs by outlet coverage before delisting:** Low-total products such as **NCC55** (`72.87` across 2 outlets) or **FDN52** (`86.92` in 1 outlet) often reflect narrow outlet distribution rather than weak demand; review distribution coverage and assortment role prior to SKU rationalization.
4. **Use customer ratings as a quality signal, not a sales forecast:** With an average rating of `3.97 / 5` and a near-zero correlation (`+0.0113`) with sales, treat low-rated items as candidates for quality or packaging review alongside customer feedback rather than expecting higher ratings alone to lift sales.
5. **Enrich future data capture for profitability & trend tracking:** Add transaction timestamps, units sold, `Item MRP`/unit price, product cost/margin, stock-out flags, and anonymized customer IDs so future dashboards can evaluate time-series growth, price elasticity, and net profitability.

## 8. How to use the dashboard

Open `PowerBI/BlinkIT_Grocery_Sales_Analysis.pbix` in Power BI Desktop to explore four dedicated pages (or browse the static PDF/PNG exports in `screenshots/` and the single-page web dashboard in `Dashboard/index.html`):

- **Page 1 — Executive Overview:** Top-level KPI cards (`Total Sales`, `Average Sales / Record`, `Unique Products`, `Outlets`, `Average Rating`), `Outlet Type` and `Location Tier` comparisons, and dropdown slicers for `Outlet Type`, `Location Tier`, and `Fat Content`.
- **Page 2 — Category & Product Analysis:** Full 16-category breakdown (`Sales by Item Type`), `Top 10 Products by Total Sales` (using a visual-level Top N = 10 filter), and `Sales by Fat Content` donut chart, filterable by `Outlet Type`, `Location Tier`, and `Fat Content`.
- **Page 3 — Outlet Performance:** Individual `Outlet Sales Ranking`, `Sales by Outlet Size`, `Sales by Establishment Year`, and a full `Outlet Performance Scorecard` table, with slicers for `Outlet Type`, `Location Tier`, and `Outlet Size`.
- **Page 4 — Key Takeaways & Notes:** Executive insights, data-preparation summary, and analytical scope boundaries. Clicking any bar, column, donut slice, or table row cross-filters the remaining visuals on that page, and KPI cards dynamically recalculate with every slicer or visual selection.

## 9. Limitations

- Sales figures are in dataset units with no stated currency, cost, margin, or profit fields, so profitability cannot be measured.
- No transaction date or time column is available, preventing seasonality or time-trend analysis.
- Average sales (`140.99`) is per product–outlet row rather than per customer order or unique product; group totals depend in part on record counts across outlets.
- Correlations are descriptive only and near zero, establishing no causal driver of sales.

## Repository structure

```text
BlinkIT-Grocery-Sales-Analysis/
├── Dashboard/
│   └── index.html                                  # Interactive Plotly web dashboard
├── Dataset/
│   └── BlinkIT Grocery Data (1).xlsx               # Original unedited source dataset
├── Notebooks/
│   ├── BlinkIT_Sales_Analysis.ipynb                # EDA, cleaning & statistical analysis
│   └── Cleaned_BlinkIT_Data.csv
├── Output/
│   ├── Charts/                                     # Matplotlib/Seaborn exploratory charts
│   └── Cleaned_BlinkIT_Data.csv                    # Cleaned analysis dataset (8,523 rows)
├── PowerBI/
│   ├── BlinkIT_Grocery_Sales_Analysis.pbix         # 4-page interactive Power BI dashboard
│   ├── BlinkIT_Cleaned_Data.pq                     # Power Query (M) cleaning script
│   ├── BlinkIT_Measures.dax                        # Explicit DAX KPI measures
│   ├── BlinkIT_Theme.json                          # BlinkIT custom Power BI theme
│   └── README.md                                   # Power BI build & model documentation
├── Reports/
│   └── BlinkIT_Grocery_Sales_Analysis_Final_Report.pdf
├── screenshots/
│   ├── dashboard.png                               # Page 1 full-canvas dashboard screenshot
│   ├── page2_category_product.png                  # Page 2 screenshot
│   ├── page3_outlet_performance.png                # Page 3 screenshot
│   ├── page4_takeaways_notes.png                   # Page 4 screenshot
│   └── dashboard.pdf                               # Full 4-page Power BI dashboard PDF export
├── index.html                                      # GitHub Pages entry point for HTML dashboard
└── README.md
```

---

*Completed as part of a Data Analyst internship project for Sapphire IQ.*
