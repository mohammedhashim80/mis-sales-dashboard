# MIS Sales Dashboard — Results Summary (verified from workbook)

Computed directly from the `Raw Sales Data` sheet of
`MIS_Sales_Report_Mohammed_Hashim.xlsx` (sample/practice dataset, FY2024).
Monthly, regional, category and rep totals were cross-checked: every view
sums to the same grand total, matching a direct sum of the raw data.

## Workbook verification

- Sheets: Raw Sales Data, MIS Dashboard, Rep Performance
- Raw data: 240 transactions x 14 columns (12 months, 5 regions, 5 categories, 8 reps, 4 channels); no missing values
- Formulas: 692 total Raw Sales Data 480, MIS Dashboard 156, Rep Performance 56
- No macros, no charts, no Power Query/DAX objects in the workbook
- Row checks pass: revenue = units x unit price; gross profit = revenue - cost
- Known limitation: dashboard KPI block is hard-coded to December (`SUMIF(..."Dec"...)`) with text targets, despite 'Total' labels

## Headline KPIs (full year, computed)

- Revenue: AED 61,677,552.25
- Target: AED 63,107,113.65  ->  achievement 97.7%
- Gross profit: AED 26,040,542.73  ->  weighted margin 42.2%
- Units sold: 60,846 | Transactions: 240 | Average deal size: AED 256,990

## Monthly trend

| Month | Revenue (AED) | Target (AED) | Achievement | Margin % |
|---|---:|---:|---:|---:|
| Jan | 5,656,674 | 5,908,418 | 95.7% | 40.7% |
| Feb | 6,357,920 | 6,122,858 | 103.8% | 40.5% |
| Mar | 4,802,105 | 5,128,165 | 93.6% | 42.8% |
| Apr | 5,735,149 | 5,715,909 | 100.3% | 42.5% |
| May | 4,355,945 | 4,514,207 | 96.5% | 43.9% |
| Jun | 4,820,767 | 5,074,422 | 95.0% | 43.6% |
| Jul | 5,348,235 | 5,388,471 | 99.3% | 39.9% |
| Aug | 3,972,146 | 4,037,942 | 98.4% | 40.6% |
| Sep | 4,694,758 | 4,775,204 | 98.3% | 42.9% |
| Oct | 4,307,888 | 4,332,824 | 99.4% | 42.5% |
| Nov | 5,749,972 | 6,071,368 | 94.7% | 42.8% |
| Dec | 5,875,993 | 6,037,324 | 97.3% | 44.4% |

## Revenue by region

| Group | Revenue (AED) | Share | Margin % | Transactions | Units |
|---|---:|---:|---:|---:|---:|
| Riyadh | 14,090,261 | 22.8% | 41.8% | 56 | 14,702 |
| Sharjah | 14,085,546 | 22.8% | 42.3% | 52 | 13,414 |
| Dubai | 12,276,742 | 19.9% | 43.3% | 46 | 11,745 |
| Jeddah | 10,846,681 | 17.6% | 42.0% | 49 | 11,031 |
| Abu Dhabi | 10,378,322 | 16.8% | 41.7% | 37 | 9,954 |

## Revenue by category

| Group | Revenue (AED) | Share | Margin % | Transactions | Units |
|---|---:|---:|---:|---:|---:|
| Food & Beverage | 13,868,858 | 22.5% | 43.0% | 48 | 14,193 |
| Automotive | 12,684,876 | 20.6% | 42.4% | 46 | 12,655 |
| Electronics | 12,545,134 | 20.3% | 43.5% | 54 | 12,847 |
| Furniture | 12,092,698 | 19.6% | 41.2% | 47 | 11,391 |
| Clothing | 10,485,986 | 17.0% | 40.5% | 45 | 9,760 |

## Sales rep scorecard (by revenue)

| Group | Revenue (AED) | Share | Margin % | Transactions | Units |
|---|---:|---:|---:|---:|---:|
| Layla Ibrahim | 10,071,956 | 16.3% | 40.3% | 35 | 9,159 |
| Hana Saeed | 9,558,842 | 15.5% | 43.4% | 33 | 9,641 |
| Ahmed Al-Rashid | 8,825,382 | 14.3% | 41.3% | 29 | 8,264 |
| Khalid Hassan | 7,664,819 | 12.4% | 40.2% | 32 | 7,903 |
| Sara Mohammed | 7,622,770 | 12.4% | 44.6% | 33 | 7,690 |
| Rami Nasser | 6,392,810 | 10.4% | 45.3% | 22 | 4,946 |
| Omar Yousef | 6,044,131 | 9.8% | 41.3% | 26 | 6,055 |
| Fatima Al-Ali | 5,496,843 | 8.9% | 42.2% | 30 | 7,188 |

## Revenue by channel

| Group | Revenue (AED) | Share | Margin % | Transactions | Units |
|---|---:|---:|---:|---:|---:|
| Direct Sales | 17,025,969 | 27.6% | 43.6% | 59 | 16,147 |
| Wholesale | 15,454,779 | 25.1% | 41.8% | 56 | 13,785 |
| Retail Store | 15,380,434 | 24.9% | 43.0% | 65 | 16,618 |
| Online | 13,816,371 | 22.4% | 40.1% | 60 | 14,296 |
