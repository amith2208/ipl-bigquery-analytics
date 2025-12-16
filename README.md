# IPL Data Engineering & Analytics Project

## 📌 Overview
This project demonstrates an end-to-end data engineering and analytics pipeline
using IPL cricket data. The raw data was first stored in Google Cloud Storage (GCS),
then ingested into Google BigQuery for transformation and analytics, and finally
visualized using a Google Sheets dashboard.

---

## 🏗️ Architecture
GCS (Raw Data Storage)  
→ BigQuery (Raw Layer)  
→ BigQuery (Analytics Layer)  
→ Google Sheets Dashboard

---

## ☁️ Data Ingestion (GCS)
- Raw IPL datasets (CSV format) were uploaded to a Google Cloud Storage bucket.
- CSV was chosen as a stable ingestion format.
- GCS acted as the landing zone for all raw datasets.

---

## 🗄️ BigQuery Raw Layer
The following raw tables were created in BigQuery from GCS:

- `match_info_raw`
- `ball_by_ball_raw`
- `players_2024_raw`
- `teams_raw`

These tables represent the source data without transformations.

---

## 🔧 BigQuery Analytics Layer
Clean and analytics-ready tables were created from the raw layer:

### Dimension Tables
- `matches`
- `players`
- `teams`

### Fact Table
- `ball_by_ball` (grain: one row per ball)

Transformations included:
- Schema validation and correction
- Fact and dimension modeling
- Data quality checks
- Performance optimization using clustering

---

## 📊 Analytics Performed
The following analytical insights were derived using SQL:

- Top run scorers
- Top wicket takers
- Team-wise total runs
- Batting strike rates
- Venue-wise run analysis
- Toss impact on match results

---

## 📈 Dashboard (Google Sheets)
An interactive IPL analytics dashboard was built using **Google Sheets**
connected directly to BigQuery via custom SQL queries. All key insights
were consolidated into a single dashboard view.

🔗 **Live Dashboard Link:**  
👉 [Click here to view the Google Sheets Dashboard](https://docs.google.com/spreadsheets/d/e/2PACX-1vQ3aUmtRHnN1vQWOBX6_Gjvaimy_2yMnMYy6s9foo5iWazUqqRu2GqkB06dUmiOq6zCrZb87oHx7T6r/pubhtml)


### Dashboard Preview
![IPL Dashboard](dashboard/google_sheets_dashboard.png)

---

## 🛠️ Tools & Technologies Used
- Google Cloud Storage (GCS)
- Google BigQuery
- SQL
- Google Sheets
- GitHub

---

## 🎯 Key Learnings
- Designing cloud-based data pipelines
- Handling corrupted source data
- Building fact and dimension tables
- Writing advanced analytical SQL
- Creating dashboards without paid BI tools

---

## 👤 Author
Amith HB