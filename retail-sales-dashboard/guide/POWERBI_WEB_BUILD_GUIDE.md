# Power BI Web (Service) Build Guide — Retail Sales Dashboard (Mac-friendly)

Power BI Desktop is Windows-only, so this guide uses **Power BI Service** (the browser version at app.powerbi.com), which works on a Mac.

> **Honest heads-up:** The browser version is more limited than Desktop. Data shaping and DAX are a bit clunkier, and some advanced features aren't available. It's fully fine for building this portfolio dashboard — just expect a slightly bumpier ride than Desktop tutorials show. If you ever get access to a Windows machine, Desktop is smoother.

---

## Step 1: Get a free Power BI account

1. Go to **app.powerbi.com**
2. Sign up with an email. Note: Power BI's free tier usually requires a **work or school email**, not gmail/outlook personal. Workarounds:
   - If you have any school alumni email (UTA?), try that
   - Otherwise you can sign up for a free Microsoft 365 Developer account which gives you a work-style email
3. Once in, you'll land on the Power BI home screen

---

## Step 2: Upload your data as a semantic model

(Microsoft changed this in mid-2026 — the old "create report from CSV" shortcut is gone. Here's the current way.)

1. First, put `retail_sales.csv` in **OneDrive** (comes free with your Microsoft account) — this makes uploading smoother
2. In Power BI Service, go to your **Workspace** (left sidebar) → **New** → **Semantic model**
3. Choose **CSV** → upload `retail_sales.csv` (or pick it from OneDrive)
4. This creates a semantic model (Power BI's name for the dataset)

Alternative (newer "Get data" browser flow):
- Click **Create** (or **New report**) → **Get data** → choose **CSV** connector → this opens a Power Query view where you can confirm column types, then load

---

## Step 3: Fix the date column

Power BI needs `order_date` recognized as a date for time-based visuals:
- In the Power Query / data view, click the `order_date` column → set **Data type → Date**
- Same idea for numeric columns (sales, profit, quantity) → make sure they're **Decimal number** / **Whole number**, not text

---

## Step 4: Create DAX measures

In the report editor, find your table in the **Data** pane → right-click → **New measure**. Add these one at a time:

```DAX
Total Sales = SUM(retail_sales[sales])
```
```DAX
Total Profit = SUM(retail_sales[profit])
```
```DAX
Profit Margin % = DIVIDE([Total Profit], [Total Sales], 0)
```
(format as Percentage)
```DAX
Total Orders = DISTINCTCOUNT(retail_sales[order_id])
```
```DAX
Avg Discount % = AVERAGE(retail_sales[discount])
```
(format as Percentage)

> Note: the YoY measure (SAMEPERIODLASTYEAR) needs a proper date table, which is fiddly in the browser. Skip it for v1 if it fights you — you can still show trend over time with a line chart by month. Add YoY later if you get Desktop access.

---

## Step 5: Build the visuals

Use the **Visualizations** pane. For each, click the visual type, then drag fields into the wells.

**Top row — 3 KPI Cards:**
- Card 1 → `Total Sales`
- Card 2 → `Total Profit`
- Card 3 → `Profit Margin %`

**Line chart — sales trend:**
- X-axis: `order_date` | Y-axis: `Total Sales` and `Total Profit`

**Clustered bar chart — sales by region:**
- Y-axis: `region` | X-axis: `Total Sales`

**Clustered bar chart — category profitability (the money shot):**
- Y-axis: `sub_category` | X-axis: `Total Profit`
- This is where Furniture's negative margin jumps out

**Slicer (filter):**
- Add a Slicer visual → field = `region` or `segment`

---

## Step 6: The insight to highlight

Furniture has ~$1.05M in sales (second-highest) but a **negative profit margin** because it's discounted way more than other categories (avg 20%+ vs ~8-9%). Your talking point:

> "The dashboard showed Furniture looked strong on revenue but was actually unprofitable — its average discount was more than double the other categories, which wiped out the margin. The lesson was that revenue alone was misleading and the discounting strategy needed rethinking."

---

## Step 7: Save and showcase

1. **Save** the report (give it a name like "Retail Sales Performance")
2. Take **screenshots** of the finished dashboard (Cmd+Shift+4 on Mac)
3. Put the screenshots in this project folder
4. Add them to the README so recruiters see it without a Power BI login
5. (Optional) Use **Share** / **Publish to web** to get a public link you can put on your resume

> Heads-up: reports built from uploaded CSVs in the Service sometimes can't be downloaded as .pbix files. That's fine for a portfolio — screenshots + a public link are what matter.

---

## If the browser version frustrates you

Fallback options that still work on Mac:
- **Tableau Public** — free, native Mac app, very polished, built exactly for portfolio dashboards. Same dataset and SQL work. You'd swap "Power BI" → "Tableau" on the resume.
- Borrow/rent a Windows environment for Power BI Desktop (Parallels, a friend's PC, a library computer)

The data and analysis you have are tool-agnostic — the insight is the same no matter what you build it in.
