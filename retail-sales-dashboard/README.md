# Retail Sales Performance Dashboard

An interactive dashboard analyzing sales trends, regional performance, and product profitability across a 3-year retail sales dataset (2022–2024, 2,000 orders).

**Tools:** Power BI (or Tableau), SQL, Excel

## Why This Project

My Infosys work centered on Excel and Jira; I built this to strengthen my Power BI and DAX skills with an end-to-end analytics workflow — from SQL data prep through dashboard design and insight generation.

## Project Structure

```
retail-sales-dashboard/
├── data/
│   └── retail_sales.csv          # 2,000 transactional records
├── sql/
│   ├── 01_monthly_sales_trend.sql
│   ├── 02_sales_by_region.sql
│   ├── 03_category_profitability.sql
│   └── 04_top_states.sql
├── guide/
│   ├── POWERBI_WEB_BUILD_GUIDE.md  # Mac-friendly browser build (start here)
│   └── POWERBI_BUILD_GUIDE.md      # Desktop version (if on Windows)
├── retail_sales_analysis.xlsx    # Excel analysis with PivotTable-style summaries + charts
└── README.md
```

## The Dataset

Each row is an order with: order_id, order_date, segment, region, state, category, sub_category, ship_mode, quantity, unit_price, discount, sales, and profit.

## Analysis Approach

1. **SQL prep** — aggregate sales/profit/margin by month, region, category, and state (see `sql/`)
2. **Excel summary** — PivotTable-style breakdowns with charts (`retail_sales_analysis.xlsx`)
3. **Power BI dashboard** — interactive visuals with DAX measures (build guide in `guide/`)

## Key Measures (DAX)

- `Total Sales`, `Total Profit`, `Profit Margin %`, `Total Orders`
- `Sales YoY` — year-over-year growth using `CALCULATE` + `SAMEPERIODLASTYEAR`

## Headline Insight

Furniture generated the second-highest revenue (~$1.05M) but ran a **negative profit margin** — driven by an average discount over 20%, far higher than other categories. Revenue alone was misleading; the discounting strategy on Furniture was eroding profitability while Technology and Office Supplies carried healthy double-digit margins.

## Status

- Data, SQL prep, and Excel analysis complete
- Power BI dashboard — in progress (following `guide/POWERBI_WEB_BUILD_GUIDE.md`)
