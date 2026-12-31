# Kora-Workplace-Supply-Ltd.-Order-Analysis-Dashboard
Order analysis and interactive Power BI dashboard using SQL Server to uncover business insights and support data driven decisions.


<img width="1280" height="640" alt="image" src="https://github.com/user-attachments/assets/42a63a73-bcc9-41f8-b34a-fae80c69bc4c" />



An analysis of 2025 order data using **SQL Server** and **Power BI**.

> Kora Workplace Supply Ltd. is a fictional company. This is a portfolio project.


## 📌 Introduction

This project examines order value trends, cancellations, product category performance, discount rates and fulfilment patterns. SQL Server was used to query, transform and analyse the data, and Power BI to visualise the findings and support business recommendations.

## 📊 Key Metrics

| Metric | Value |
|---|---|
| Total orders | 6,001 |
| Non-cancelled orders | 5,782 |
| Cancellation rate | 3.65% |
| Non-cancelled order value | ₦17.11bn |
| Highest branch cancellation rate | Enugu (4.18%) |
| Top category by non-cancelled value | Fit-out (₦4.29bn) |
| Peak month | November (about ₦2.66bn) |
| Orders fulfilled by South West branch | 3,382 (56.36%) |


## 🧰 Tools Used

SQL Server · Power BI


## 🛠️ Skills and Concepts Demonstrated

**SQL Server**

- Joins across multiple tables
- Aggregation with `SUM()`, `COUNT()` and `GROUP BY`
- Conditional aggregation with `CASE WHEN`
- Cancellation and weighted discount rate calculations
- Analytical views for Power BI
- Data validation and reconciliation

**Power BI**

- SQL Server connection
- KPI cards, line, column and bar charts, and matrix visuals
- Dashboard design and formatting

**Analytics**

- Exploratory, trend and comparative analysis
- KPI development
- Geographical analysis
- Business recommendations


## Dashboard Presentation

<img width="1313" height="741" alt="Kora Workplace Project 1 Dashboard" src="https://github.com/user-attachments/assets/838cbffd-5c63-48de-a491-e5cac034c7fd" />


## 🔍 Analysis and Interpretation

**Monthly trend.** Order value stayed below ₦1bn from January to April, rose sharply in May and peaked in November at about ₦2.66bn, before declining in December.

**Branch cancellations.** Enugu had the highest rate (4.18%), followed by Abuja (3.84%) and Port Harcourt (3.70%). Bauchi had the lowest (3.39%). The differences are small, and Lagos had the largest number of cancellations.

**Product categories.** Fit-out (₦4.29bn), Meeting Rooms (₦3.62bn) and Computing (₦2.40bn) led non-cancelled order value. Their weighted discount rates were 18.96%, 18.92% and 3.43%. Because these are different products, the gap alone does not show whether discounts are effective.

**Fulfilment.** The South West branch fulfilled 3,382 orders: 3,212 from South West customers and 170 from other regions.

**Cancelled value.** August (₦102.29m) and November (₦86.68m) recorded the highest cancelled order values.

## ✅ Conclusions and Recommendations

1. Record and review cancellation reasons, prioritising Lagos for volume and Enugu for rate.
2. Compare quantities, order values and margins across discount levels within each category.
3. Investigate why 170 orders from other regions were fulfilled by the South West branch.
4. Monitor monthly cancellation rates and plan stock around demand, using more years of data to confirm seasonality.

<img width="1317" height="735" alt="Kora Workplace Project 1 Recommendation Note" src="https://github.com/user-attachments/assets/a91af694-0e66-4095-bca8-f3da01392bfa" />
