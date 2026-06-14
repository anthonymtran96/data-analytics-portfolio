# Power BI Build Guide — Retail Sales Dashboard

This is a step-by-step guide to build the dashboard yourself in Power BI Desktop. Take your time; the whole thing is a couple of hours the first time.

> **Note for Mac users:** Power BI Desktop is Windows-only. On a Mac you have two options:
> 1. Use a free Power BI account at app.powerbi.com (web version — more limited but works for this)
> 2. Better: many people use Power BI for the resume line, but if it's a hurdle, **Tableau Public** (free, runs on Mac, very popular) builds the same dashboard. The data and SQL here work identically. If you go Tableau, just swap "Power BI" for "Tableau" on your resume.

---

## Step 0: Get the data ready

You have `data/retail_sales.csv` — that's your single source. You can load it directly, or run the SQL scripts in `sql/` first if you want to show the SQL prep step (recommended, since SQL is on your resume).

---

## Step 1: Install & load data

1. Download **Power BI Desktop** (free) from Microsoft, or sign in at app.powerbi.com
2. **Home → Get Data → Text/CSV** → select `retail_sales.csv` → **Load**
3. You'll see your table in the Fields pane on the right

---

## Step 2: Create your DAX measures

These are the calculated metrics. **Home → New Measure** (or right-click the table → New Measure) and paste each one:

```DAX
Total Sales = SUM(retail_sales[sales])
```

```DAX
Total Profit = SUM(retail_sales[profit])
```

```DAX
Profit Margin % = DIVIDE([Total Profit], [Total Sales], 0)
```
(then set its format to Percentage in the Measure tools ribbon)

```DAX
Total Orders = DISTINCTCOUNT(retail_sales[order_id])
```

For year-over-year (this is the one interviewers like to ask about):
```DAX
Sales YoY = 
VAR CurrentSales = [Total Sales]
VAR PriorSales =
    CALCULATE([Total Sales], SAMEPERIODLASTYEAR('retail_sales'[order_date]))
RETURN
    DIVIDE(CurrentSales - PriorSales, PriorSales, 0)
```
> For YoY to work, Power BI needs to treat order_date as a date. Click the column → Column tools → Data type = Date. You may need to mark a date table (Modeling → Mark as Date Table) — if YoY gives errors, that's the fix.

---

## Step 3: Build the visuals (4 visuals = 1 clean page)

Drag these from the Visualizations pane onto the canvas. For each, drag the listed fields into the wells.

**Visual 1 — KPI cards (top row)**
- Insert 3 **Card** visuals
- Card 1: `Total Sales` | Card 2: `Total Profit` | Card 3: `Profit Margin %`

**Visual 2 — Line chart: Sales trend over time**
- **Line chart**
- X-axis: `order_date` (set to Month hierarchy)
- Y-axis: `Total Sales` and `Total Profit`

**Visual 3 — Map or bar: Sales by region/state**
- **Map** visual: Location = `state`, Bubble size = `Total Sales`
- (or a **Clustered bar chart**: Axis = `region`, Values = `Total Sales`)

**Visual 4 — Bar chart: Category profitability**
- **Clustered bar chart**
- Y-axis: `sub_category`
- X-axis: `Total Profit`
- This is where the **Furniture insight** jumps out — Furniture sub-categories show negative/low profit despite high sales.

**Add a slicer (filter):**
- **Slicer** visual → field = `region` or `segment`. Lets viewers filter the whole page.

---

## Step 4: Polish

- Give the page a title text box: "Retail Sales Performance — 2022–2024"
- Pick a consistent color theme (View → Themes)
- Align visuals to a grid so it looks clean

---

## Step 5: The insight to write up (and talk about in interviews)

When you build Visual 4, you'll see it clearly: **Furniture generates over $1M in sales but runs a near-zero/negative profit margin because of heavy discounting (avg ~20%+), while Technology and Office Supplies carry healthy margins.**

That's your headline finding. In an interview:
> "The dashboard surfaced that Furniture was our highest-discount category — averaging over 20% off — which pushed its margin negative even though revenue looked strong. The takeaway was that revenue alone was misleading; the discounting strategy on Furniture was eroding profitability."

Write this up in the README once you've built it and confirmed the numbers.

---

## Step 6: Publish & screenshot

- Save the `.pbix` file into this project folder
- Take 1–2 screenshots of the finished dashboard → save them in this folder
- Add the screenshots to the README so recruiters see the dashboard without opening Power BI
- (Optional) Publish to Power BI Service and add a "View live dashboard" link

---

## What goes in this repo when you're done

- `retail_sales.pbix` (your dashboard file)
- `dashboard_screenshot.png` (1–2 images)
- Updated README with your real insight and the screenshot embedded
