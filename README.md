# Healthcare Claims Analytics — SQL + Power BI

## Project Overview
End-to-end data analytics project analysing fictional US health insurance 
claims data using PostgreSQL for data modelling and querying, and Power BI 
for interactive dashboard visualisation.

## Tools Used
- PostgreSQL + pgAdmin
- Power BI Desktop
- SQL (Joins, Aggregations, CASE, CTEs, Subqueries)

## Database Schema
- **patients** — 20 patient records with demographics and insurance plan
- **providers** — 10 healthcare providers with specialty information  
- **claims** — 40 claims records linking patients and providers

## SQL Queries Cover
1. Revenue summary and denial rate
2. Claims status breakdown
3. Monthly revenue trend
4. Top diagnosed conditions by cost
5. Approval rate by insurance plan
6. Provider performance scorecard
7. Claims by patient age group
8. Denied claims detail
9. High Value vs Standard classification (CTE)
10. Patients with zero denied claims (Subquery)

## Power BI Dashboard
Interactive dashboard with 5 visuals and 2 slicers:
- KPI Cards: Total Claims, Total Billed, Approval Rate %
- Donut Chart: Claims by Status
- Line Chart: Monthly Claims Volume Trend
- Bar Chart: Avg Days to Settle by Provider
- Stacked Bar: Billed vs Approved by Insurance Plan

## Key Insights
- Overall approval rate: ~89%
- Oncology and Neurology generate highest claim values
- Gold plan patients show highest approval rates
- Average claim settlement time: ~16 days