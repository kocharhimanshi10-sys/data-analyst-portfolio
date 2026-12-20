# E-Commerce Sales & Profit Dashboard (Excel)

An interactive Excel workbook analyzing **250 simulated e-commerce orders** across 2026 (Jan–Nov) to track revenue, profitability, and channel performance.

## Business Questions Answered
- What are the overall revenue, profit, profit margin, total orders, average order value (AOV), and units sold?
- Which product categories and regions drive the highest revenue and profit?
- How do revenue and profit trend month-over-month across 2026?
- How is total revenue distributed across sales channels (Website, Mobile App, Marketplace)?

## Workbook Structure
- **`Dashboard`**: Executive overview featuring **6 dynamic KPI cards** and **4 embedded charts**:
  - Revenue & Profit by Category (Bar Chart)
  - Revenue & Profit by Region (Bar Chart)
  - Monthly Revenue & Profit Trend (Line Chart)
  - Revenue Share by Channel (Pie Chart)
- **`Raw_Data`**: 250 order-level records with automated row formulas for Net Revenue, Total Cost, Profit, and Month (`TEXT`), plus color-scale conditional formatting on Profit.
- **`Summary_Tables`**: Dynamic rollup tables built with `SUMIF` and `COUNTIF` that power all dashboard visuals automatically when data changes.

## Tools & Excel Functions Used
- `SUM`, `AVERAGE`, `COUNTA`, `IF`
- `SUMIF`, `COUNTIF`, `TEXT`
- Conditional Formatting (3-color scale)
- Embedded Bar, Line, and Pie Charts

## How to View
Download `ecommerce_sales_dashboard.xlsx` and open it in Microsoft Excel, LibreOffice Calc, or Google Sheets.

## Key Metrics Snapshot (Jan–Nov 2026)

| Metric | Value |
|--------|-------|
| Total Revenue | $40,668.35 |
| Total Profit | $22,461.35 |
| Profit Margin | 55.2% |
| Total Orders | 250 |
| Average Order Value (AOV) | $162.67 |
| Units Sold | 883 |

### Top Highlights
- **Top Category:** Electronics ($19,227.00 revenue, $9,980.00 profit)
- **Top Region by Revenue:** South ($11,778.00), closely followed by West ($11,753.15 revenue, highest profit at $6,474.15)
- **Revenue by Channel:** Marketplace (37.3%), Mobile App (33.7%), Website (29.0%)
