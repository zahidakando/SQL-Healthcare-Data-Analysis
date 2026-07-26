# 🏥 SQL Healthcare Data Analysis

## 🧾 Project Overview

A **SQL-based analysis project** exploring hospital operations data — covering patient counts, doctor availability, department performance, medical expenses, and length of stay. The project uses SQL queries with aggregate functions, grouping, and date calculations to generate hospital management insights.

**Business Problem:** Hospital administrators need to track which departments handle the most patients, where medical expenses are highest, how long patients stay, and how these metrics vary by city and month — all of which requires structured querying across patient records rather than manual review.

## 🗂️ Dataset

**Table: Hospital**
- `hospital_name`, `department`, `location`
- `patients_count`, `doctors_count`
- `admission_date`, `discharge_date`
- `medical_expenses`

## 🔍 Queries & Insights Covered

1. **Total Patients per Hospital** — ranks hospitals by total patient volume
2. **Average Doctors per Hospital** — compares staffing levels across hospitals
3. **Top 3 Departments by Patient Volume** — identifies highest-demand departments
4. **Hospital with Maximum Medical Expenses** — flags the highest-cost hospital
5. **Daily Average Medical Expenses** — normalizes cost by length of stay
6. **Longest Hospital Stay** — finds the single longest patient stay using date difference
7. **Total Patients per City** — geographic distribution of patient volume
8. **Average Length of Stay per Department** — compares treatment duration across departments
9. **Department with Lowest Patient Volume** — identifies underutilized departments
10. **Monthly Medical Expenses Report** — aggregates expenses by month using `DATE_TRUNC`

## 🛠️ Tools & Techniques Used

- **SQL (PostgreSQL)** — aggregate functions (`SUM`, `AVG`), `GROUP BY`, `ORDER BY`, `LIMIT`
- **Date Functions** — `DATE_TRUNC` for monthly grouping, date subtraction for length-of-stay calculations
- **NULL Handling** — `NULLIF` used to safely avoid division-by-zero in average expense calculations
- **Ranking & Filtering** — `LIMIT` used to extract top/bottom performers (top departments, longest stay, lowest patient count)

## 📁 Repository Contents

- `hospital_analysis.sql` — Full SQL script with all 10 queries

## 💡 What I Learned

This project deepened my understanding of how **date-based calculations** (like length of stay) combine with aggregate functions to answer operational questions — for example, average length of stay needed both a date subtraction and a `GROUP BY`. I also learned to use `NULLIF` to handle edge cases safely, avoiding division errors when admission and discharge dates were the same.

## 🎯 Skills Demonstrated

This project demonstrates the ability to write **PostgreSQL queries with aggregation, date logic, and ranking** to answer real hospital management questions — spanning patient volume, staffing, cost analysis, and length-of-stay trends.

---

`#SQL` `#PostgreSQL` `#DataAnalysis` `#HealthcareAnalytics` `#MIS`
