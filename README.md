# 🏥 Hospital Patient Visits Analytics Dashboard

> **Role:** Data Analyst | **Client:** Mid-sized Healthcare Clinic  
> **Difficulty:** Intermediate  
> **Tools:** SQL (MySQL) · Power Query · Tableau Desktop

---

## 📋 Project Overview

This project involved building an **interactive Tableau dashboard** for a hospital that recently acquired Tableau licenses with no prior usage. The goal was to turn raw patient visit data into clear, actionable insights about:

- Patient demographics and age distribution
- Most common diagnoses (ICD codes)
- Visit frequency and high-utilizer identification
- Most performed procedures (CPT codes)

---

## 📁 Repository Structure

```
├── data/
│   ├── raw/
│   │   └── patient_visits.csv       ← Original dataset (source of truth)
│   └── processed/
│       └── visits.csv               ← Cleaned & transformed dataset
├── sql/
│   └── clean_patient_visits.sql     ← SQL scripts for cleaning & exploration
├── dashboard/
│   └── dashboard-of-patient-visits.png  ← Final Tableau dashboard screenshot
└── README.md
```

---

## 🔍 Business Questions Answered

| # | Question | Answer |
|---|----------|--------|
| 1 | What does the patient population look like by age? | Age group 40–64 is the largest (97 patients) |
| 2 | What are the top diagnoses? | I10 (Hypertension) is #1 with 19 occurrences |
| 3 | How many visits does the average patient have? | **1.03** visits on average |
| 4 | Which CPT codes are most frequent? | 99213 is the top procedure code (7 times) |

---

## ⚙️ Workflow Summary

### 1. Data Cleaning (Power Query + SQL)
- Converted `visit_date` and `date_of_birth` columns from text to proper DATE format
- Calculated patient age using `TIMESTAMPDIFF(YEAR, date_of_birth, CURDATE())`
- Created age bands: `0–17`, `18–39`, `40–64`, `65+`
- Separated data into two tables: `patients` and `visits`

### 2. Data Quality Challenge — Patient ID Issue ⚠️
The original `patient_id` field **did not uniquely identify patients**. The same ID was assigned to different individuals with different dates of birth and genders. 

**Solution:** Created a new row-level unique identifier in Power Query to accurately represent each distinct patient record.

### 3. Business Requirement Adaptation
The task required identifying **"High Utilizers" (4+ visits)**. After analysis:
- Maximum visits per patient: **3**
- 4 patients had 2 visits
- The majority had only 1 visit

**Adaptation:** Instead of forcing a non-existent category, the dashboard shows **Top Patients by Visit Count** — a more honest and useful representation of the data.

---

## 📊 Dashboard Features

- **Age Group Distribution** — Bar chart showing patient count per age band
- **Top 10 ICD Diagnoses** — Most common conditions by frequency
- **Top Patients by Visits** — Ranked table of most frequent visitors
- **CPT Code Frequency** — Most performed procedures
- **Number of ICD codes** — Full diagnosis count chart
- **Average Visits KPI** — 1.03 visits per patient
- **Interactive Filters** — Filter by Age Group and Patient Sex

---

## 🧰 Tech Stack

| Tool | Purpose |
|------|---------|
| MySQL | Data exploration & initial cleaning |
| Power Query | Data transformation & unique ID creation |
| Tableau Desktop | Dashboard design & visualization |

---

## 💡 Key Insights

1. **Hypertension (I10)** is the most diagnosed condition — 19 cases
2. **Ages 40–64** represent the largest patient group (97 patients)
3. **Low visit frequency** — most patients visit only once, suggesting mostly acute care
4. **99213** (office visit, moderate complexity) is the most common procedure

---

*Project completed as part of a data analytics portfolio challenge.*