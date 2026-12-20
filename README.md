# MIS Sales Dashboard — Automated Sales Reporting (Excel)

**Tools:** Microsoft Excel (formulas) · SQL (example queries)
**Author:** Mohammed Hashim — Data Analyst, Dubai

## Overview

A monthly MIS (Management Information System) sales report built in
Excel. One raw-data sheet feeds a formula-driven dashboard and a sales
rep scorecard — add transactions to the raw data and the reports update
automatically, with no macros.

The workbook (`MIS_Sales_Report_Mohammed_Hashim.xlsx`) contains a
**sample/practice dataset**: 240 sales transactions for FY2024
(20 per month, Jan–Dec), covering 5 regions (Dubai, Abu Dhabi, Sharjah,
Riyadh, Jeddah), 5 product categories, 8 sales reps and 4 channels.
It demonstrates the reporting structure and formulas; it is not
presented as a real company's live data.

## Workbook structure (verified from the file)

| Sheet | Contents |
|---|---|
| `Raw Sales Data` | 240 transactions × 14 columns (month, region, category, rep, channel, units, price, revenue, cost, profit, margin %, target, achievement %). Margin % and Achievement % are formulas. |
| `MIS Dashboard` | KPI block, 12-month revenue trend table (revenue, cost, profit, margin %, units, transactions, target, achievement %), revenue by region and by category. All values are `SUMIF` / `COUNTIF` / `AVERAGEIF` formulas linked to the raw data. |
| `Rep Performance` | Scorecard for 8 sales reps: revenue, units, transactions, average deal size, gross profit, margin % and a performance flag — all formula-driven. |

In total the workbook contains **692 formulas** and no macros, so the
report refreshes as soon as new rows are added to the raw data.

## Key results (computed from the workbook data)

- FY2024 revenue **AED 61,677,552** vs target **AED 63,107,114** —
  **97.7% achievement**. Gross profit AED 26,040,543, a weighted gross
  margin of **42.2%**. Total units sold: 60,846 across 240 transactions
  (average deal size ≈ AED 256,990).
- Best month: **February** (AED 6,357,920, 103.8% of target). Only
  February and April (100.3%) reached target; the lowest month was
  August (AED 3,972,146).
- Top region: **Riyadh** (AED 14,090,261, 22.8% of revenue), just ahead
  of Sharjah (AED 14,085,546). Highest regional margin: Dubai (43.3%).
- Top category: **Food & Beverage** (AED 13,868,858, 22.5% of revenue).
  Highest category margin: Electronics (43.6%); lowest: Clothing (40.5%).
- Top sales rep by revenue: **Layla Ibrahim** (AED 10,071,956 from
  35 transactions). Highest rep margin: Rami Nasser (45.3%).
- Top channel: Direct Sales (AED 17,025,969, 27.6% of revenue).

Full verified tables: see [`results_summary.md`](results_summary.md).

## Screenshots

![MIS Dashboard](01_MIS_Dashboard.png)

![Monthly Trend](02_Monthly_Trend_Table.png)

![Rep Performance](03_Rep_Performance.png)

![Regional Analysis](04_Regional_Category_Analysis.png)

![Raw Data](05_Raw_Data_Preview.png)

## Known limitation (kept honest)

The KPI block at the top of the `MIS Dashboard` sheet is hard-coded to
**December** (`SUMIF(...,"Dec",...)`) while its labels say "Total", and
its target cells are stored as text. The monthly, regional, category
and rep tables are correct full-year formulas. A clean fix is to either
relabel the KPI block "December KPIs" or point the formulas at the
full-year totals row — noted here rather than hidden.

## Files

- `MIS_Sales_Report_Mohammed_Hashim.xlsx` — the Excel MIS report (3 sheets)
- `01_MIS_Dashboard.png` … `05_Raw_Data_Preview.png` — screenshots
- `results_summary.md` — verified results computed from the workbook
- `mis_sales_queries.sql` — example SQL queries that reproduce these MIS
  tables from a `sales_transactions` table with the same structure
  (labelled as examples; not run on company data)
- `INTERVIEW_NOTES.md` — plain-English explanation and interview Q&A

## Contact

**Mohammed Hashim** — Data Analyst | Dubai
Portfolio: https://mohammedhashim80.github.io
