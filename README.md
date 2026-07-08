<div align="center">

# 🚦 Road Accident Analysis Dashboard

[![Typing SVG](https://readme-typing-svg.demolab.com?font=Poppins&weight=600&size=28&pause=1000&color=36BCF7&center=true&vCenter=true&width=700&lines=Road+Accident+Analysis;SQL+Server+%7C+Power+BI;Business+Intelligence+Project)](https://git.io/typing-svg)

![SQL Server](https://img.shields.io/badge/SQL%20Server-Database-CC2927?style=flat-square&logo=microsoftsqlserver&logoColor=white)
![SSMS](https://img.shields.io/badge/SSMS-SQL%20Development-0078D4?style=flat-square&logo=microsoft&logoColor=white)
![SQL](https://img.shields.io/badge/SQL-Queries-336791?style=flat-square)
![Power BI](https://img.shields.io/badge/Power%20BI-Dashboard-F2C811?style=flat-square&logo=powerbi&logoColor=black)
![Microsoft Excel](https://img.shields.io/badge/Microsoft%20Excel-Dataset-217346?style=flat-square&logo=microsoftexcel&logoColor=white)
![Git](https://img.shields.io/badge/Git-Version%20Control-F05032?style=flat-square&logo=git&logoColor=white)
![GitHub](https://img.shields.io/badge/GitHub-Repository-181717?style=flat-square&logo=github&logoColor=white)

</div>

> An end-to-end **Business Intelligence** project that analyzes UK Road Accident data using **SQL Server** and **Power BI** to uncover accident trends, casualty distributions, and key business insights through interactive dashboards.

---

## 📌 Project Overview

Road accidents remain one of the leading causes of injuries and fatalities worldwide. Understanding accident patterns is essential for improving road safety, resource allocation, and policy making.

This project transforms raw UK road accident data into meaningful business insights by combining SQL-based data analysis with an interactive Power BI dashboard.

The project demonstrates a complete analytics workflow including database creation, SQL querying, KPI generation, dashboard development, and business reporting.

---

## 📊 Dashboard Preview

![Dashboard](Power%20BI/Dashboard.png)

---

## 🎯 Project Objectives

- Analyze current year road accident casualties
- Compare current year and previous year accident trends
- Study accident severity distribution
- Identify vehicle categories contributing to maximum casualties
- Analyze accident patterns by road type
- Compare Urban and Rural accident distribution
- Evaluate the impact of weather and road surface conditions
- Analyze daylight vs darkness accidents
- Identify accident hotspots using geographical analysis
- Build an interactive Business Intelligence dashboard

---

## 🛠 Tech Stack

| Tool | Purpose |
|------|----------|
| Microsoft SQL Server | Database Creation & Analysis |
| SQL Server Management Studio (SSMS) | SQL Development |
| Microsoft Power BI | Dashboard & Data Visualization |
| Microsoft Excel | Dataset Source |

---

## 🔄 Project Workflow

```text
                              Dataset (CSV / Excel)
                                        │
                                        ▼
                              SQL Server Database
                                        │
                                        ▼
                          Data Cleaning & SQL Analysis
                                        │
                                        ▼
                          Business Intelligence Queries
                                        │
                                        ▼
                                Power BI Dashboard
                                        │
                                        ▼
                                Business Insights
```

---

## 📂 Project Structure

```text
road-accident-analysis/
│
├── Dataset/
│   ├── Road_Accident_Data.xlsx
│   └── road_accident.csv
│
├── Documentation/
│   └── SQL_Analysis_Report.pdf
│
├── Images/
│   ├── Dashboard.png
│   ├── KPI_Cards.png
│   ├── Monthly_Trend.png
│   ├── Vehicle_Wise_Casualties.png
│   ├── Area_Type.png
│   ├── Road_Type.png
│   ├── Light_Conditions.png
│   ├── Casualties_Location_Map.png
│   ├── Road_Surface.png
│   └── Weather_Conditions.png
│
├── Power BI/
│   ├── Road_Accident_Analysis.pbix
│   ├── Dashboard.pdf
│   └── Dashboard.png
│
├── SQL/
│   ├── Road_Accident_Database.sql
│   └── Road_Accident_Queries.sql
│
├── README.md
└── .gitignore
```

---

## 📈 Dashboard Features

### 📊 KPI Cards

Displays key performance indicators including:

- Total Current Year Casualties
- Total Current Year Accidents
- Current Year Fatal Casualties
- Current Year Serious Casualties
- Current Year Slight Casualties

![KPI Cards](Images/KPI_Cards.png)

---

### 🚗 Vehicle-wise Casualties

Analyzes casualty distribution across different vehicle categories.

- Cars
- Goods Vehicles
- Two Wheelers
- Agricultural Vehicles
- Buses
- Others

![Vehicle Wise Casualties](Images/Vehicle_Wise_Casualties.png)

---

### 📅 Monthly Casualty Trend

Compares current year and previous year casualties across all months.

![Monthly Trend](Images/Monthly_Trend.png)

---

### 🌆 Casualties by Area Type

Visualizes the percentage distribution of casualties between Urban and Rural areas.

![Area Type](Images/Area_Type.png)

---

### 🛣 Casualties by Road Type

Shows casualty distribution across different road categories.

- Single Carriageway
- Dual Carriageway
- Roundabout
- One Way Street
- Slip Road

![Road Type](Images/Road_Type.png)

---

### 🌞 Casualties by Light Conditions

Compares accidents occurring during Daylight and Darkness.

![Light Conditions](Images/Light_Conditions.png)

---

### 🗺 Casualties by Location

Interactive geographical visualization of accident locations.

![Location Map](Images/Casualties_Location_Map.png)

---

### Road Surface Filter

- Dry
- Wet
- Snow / Ice
- Flood

![Road Surface](Images/Road_Surface.png)

---

### Weather Filter

- Fine
- Rain
- Fog
- Snow
- Other

![Weather Conditions](Images/Weather_Conditions.png)

---

## 🗄 SQL Analysis

The SQL implementation includes:

- Database Creation
- Data Import
- Aggregate Functions
- GROUP BY
- ORDER BY
- CASE Statements
- Window Functions
- HAVING Clause
- Percentage Calculations
- Comparative Year Analysis
- Top-N Analysis
- Conditional Grouping

The complete SQL documentation is available in:

📄 **Documentation/SQL_Analysis_Report.pdf**

---

## 📊 Business Insights

- Total casualties decreased by **11.9%** compared to the previous year.
- Cars accounted for the highest number of casualties among all vehicle categories.
- Urban areas contributed approximately **62%** of total casualties.
- Single carriageways recorded the highest casualty count.
- Most accidents occurred during daylight conditions.
- Fine weather recorded the highest number of casualties in the dataset.
- Birmingham reported the highest number of casualties among all local authorities.

---

## 🚀 Installation

### 1. Clone the Repository:

```bash
git clone https://github.com/RakshatTiwari/road-accident-analysis.git
```

### 2. Create the Database:

Execute:

```
SQL/Road_Accident_Database.sql
```

using SQL Server Management Studio.

### 3. Import Dataset:

Import

```
Dataset/road_accident.csv
```

using

```
Tasks → Import Flat File
```

### 4. Execute SQL Queries:

Run

```
SQL/Road_Accident_Queries.sql
```

to generate all analytical outputs.

### 5. Open Power BI Dashboard:

Open

```
Power BI/Road_Accident_Analysis.pbix
```

using Microsoft Power BI Desktop.

---

## 📄 Documentation

| Document | Description |
|-----------|-------------|
| SQL_Analysis_Report.pdf | Complete SQL Queries and Outputs |
| Road_Accident_Database.sql | Database Creation Script |
| Road_Accident_Queries.sql | SQL Analysis Queries |

---

## 💡 Future Enhancements

- Real-time SQL Server integration
- Predictive accident analysis using Machine Learning
- Time-series forecasting
- Additional KPIs and drill-through pages
- Interactive web deployment using Power BI Service

---

## 👨‍💻 Author

**Rakshat Tiwari**

---

<div align="center">

### ⭐ If you found this project useful, consider giving it a Star!

</div>