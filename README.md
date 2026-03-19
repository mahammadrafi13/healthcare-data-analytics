![Python](https://img.shields.io/badge/Tool-Python-blue)
![MySQL](https://img.shields.io/badge/Tool-MySQL-orange)
![Power BI](https://img.shields.io/badge/Tool-Power%20BI-yellow)
![DAX](https://img.shields.io/badge/Language-DAX-purple)
![Domain](https://img.shields.io/badge/Domain-Healthcare%20Analytics-red)
![Project](https://img.shields.io/badge/Type-End--to--End%20Analytics-green)
![Status](https://img.shields.io/badge/Status-Completed-brightgreen)

# 🏥 Hospital Healthcare Analysis Dashboard

# 📌 Project Overview

This project is a complete end-to-end healthcare data analytics project
built using Python, MySQL, and Power BI to analyze patient data,
hospital performance, billing patterns, and treatment outcomes.

The dashboard provides actionable insights into:

-   Patient admission and demographic trends
-   Medical condition distribution
-   Hospital billing and cost analysis
-   Medication usage patterns
-   Insurance provider performance
-   Test result outcomes
-   Age group and gender-based analysis

This project demonstrates strong skills in data cleaning, SQL analysis,
DAX, visualization design, and end-to-end analytical workflow.


# 🎯 Business Problem

Healthcare organizations often struggle with:

-   Understanding which medical conditions drive highest costs
-   Monitoring patient admission trends over time
-   Tracking hospital performance and billing efficiency
-   Identifying medication usage patterns per condition
-   Analyzing insurance provider cost distribution
-   Measuring test result outcomes across conditions

This dashboard helps decision-makers quickly identify performance gaps
and optimization opportunities in healthcare operations.

# 📁 Repository Structure

📁 healthcare-data-analytics
│
├── 📄 healthcare_data_analysis.py   ← Step 2: Python Data Cleaning
├── 📄 import_to_sql.py              ← Step 3: MySQL Import using SQLAlchemy
├── 📄 healthcare_analysis.sql       ← Step 3: SQL Analysis Queries
├── 📊 healthcare_dataset.csv        ← Step 1: Original Raw Dataset
├── 📊 healthcare_cleaned.csv        ← Step 2: Cleaned Dataset
├── 📊 healthcare_dashboard.pbix     ← Step 4: Power BI Dashboard
├── 🖼️ healthcare_dashboard_1.jpg    ← Page 1 Screenshot
├── 🖼️ healthcare_dashboard_2.jpg    ← Page 2 Screenshot
├── 🖼️ healthcare_dashboard_3.jpg    ← Page 3 Screenshot
└── 📄 README.md                     ← Project Documentation


# 📂 Dataset Description

The dataset includes:

-   Name
-   Age
-   Gender
-   Blood Type
-   Medical Condition
-   Date of Admission
-   Doctor
-   Hospital
-   Insurance Provider
-   Billing Amount
-   Room Number
-   Admission Type
-   Discharge Date
-   Medication
-   Test Results

| Detail | Info |
|---|---|
| Source | Kaggle — Healthcare Dataset |
| Original Rows | 55,500 |
| Clean Rows | 54,860 |
| Columns | 15 |
| Removed | 534 duplicates + 106 negative billing rows |

The data was cleaned, transformed, and imported into MySQL before visualization.

# 🛠 Tools & Technologies Used

| Tool | Purpose |
|---|---|
| Excel | Initial data exploration |
| Python (Pandas, NumPy) | Data cleaning & preprocessing |
| MySQL | Data storage & SQL analysis |
| SQLAlchemy | Python to MySQL connection |
| Power BI Desktop | Interactive dashboard |
| DAX Measures | Calculated KPIs |

# 🔄 Project Workflow

```
Excel → Python → MySQL → Power BI
```

# 📋 Step-by-Step Process

### Step 1: Data Exploration (Excel)
- Opened raw dataset in Excel
- Identified 15 columns and 55,500 rows
- Spotted data quality issues (inconsistent name casing, negative billing)


### Step 2: Data Cleaning (Python)
**File:** `healthcare_data_analysis.py`

Cleaning steps performed:
- Checked missing values → **0 missing values** ✅
- Removed **534 duplicate rows**
- Fixed inconsistent **name casing** using `.str.title()`
- Removed **106 negative billing amount** rows
- Rounded billing amounts to **2 decimal places**
- Saved cleaned data as `healthcare_cleaned.csv`

# Key cleaning operations
df = df.drop_duplicates()
df['Name'] = df['Name'].str.title()
df = df[df['Billing Amount'] > 0]
df['Billing Amount'] = df['Billing Amount'].round(2)
df.to_csv('healthcare_cleaned.csv', index=False)


### Step 3: Database & SQL Analysis (MySQL)
**Files:** `import_to_sql.py` | `healthcare_analysis.sql`

Data was imported into MySQL using **SQLAlchemy** and **Pandas**:

engine = create_engine('mysql+mysqlconnector://root:password@localhost/healthcare_db')
df.to_sql('patients', con=engine, if_exists='replace', index=False)

**10 SQL Analysis Queries performed:**

| # | Query | Insight |
| Q1 | Total Patients | 54,860 patients |
| Q2 | Most Common Conditions | Arthritis (9,207) is most common |
| Q3 | Gender Distribution | Male 27,449 vs Female 27,411 |
| Q4 | Avg Age per Condition | All conditions avg ~51 years |
| Q5 | Blood Type Distribution | A- most common (6,898) |
| Q6 | Hospital Billing | Johnson PLC highest ($1.08M) |
| Q7 | Avg Billing per Condition | Obesity highest ($25,804) |
| Q8 | Most Used Medications | Lipitor (11,038 prescriptions) |
| Q9 | Admission Type | Elective (18,473) most common |
| Q10 | Avg Length of Stay | Asthma longest (15.7 days) |


### Step 4: Power BI Dashboard
**File:** `healthcare_dashboard.pbix`

# 📐 Data Modeling Approach

-   Single flat table loaded into Power BI from `healthcare_cleaned.csv`
-   DAX measures created for calculated KPIs
-   Age Group calculated column created using SWITCH(TRUE())
-   Year slicer connected to Date of Admission column
-   Navigation buttons configured for multi-page interaction

# 📊 Key DAX Measures

```
Avg Stay Days =
AVERAGEX(
    healthcare_cleaned,
    DATEDIFF([Date of Admission], [Discharge Date], DAY)
)

Avg Admissions Per Day =
DIVIDE(
    COUNTROWS(healthcare_cleaned),
    DATEDIFF(MIN([Date of Admission]), MAX([Date of Admission]), DAY)
)

%GT =
DIVIDE(
    COUNTROWS(healthcare_cleaned),
    CALCULATE(COUNTROWS(healthcare_cleaned), ALL(healthcare_cleaned)),
    0
) * 100

Age Group =
SWITCH(
    TRUE(),
    healthcare_cleaned[Age] < 18, "0-17 (Child)",
    healthcare_cleaned[Age] < 35, "18-34 (Young Adult)",
    healthcare_cleaned[Age] < 50, "35-49 (Adult)",
    healthcare_cleaned[Age] < 65, "50-64 (Middle Age)",
    "65+ (Senior)"
)
```

# 📈 Dashboard Features

# 🔹 Page 1 -- Overview

-   KPI Cards: Total Patients, Total Billing, Avg Billing Amount, Avg Admissions Per Day, Total Hospitals
-   Treemap: Average Billing Amount by Medical Condition
-   Clustered Bar Chart: Admissions by Age Group and Gender
-   Pie Chart: Gender Distribution
-   Table: Patients by Medical Condition with %GT data bars
-   Bar Chart: Blood Type Distribution
-   Navigation Buttons: Overview, Patient Analysis, Hospital & Insurance

# 🔹 Page 2 -- Patient Analysis

-   KPI Cards: Patients Admitted, Male Admissions, Female Admissions, Count of Doctor, Total Hospitals
-   Year Slicer: 2019-2024
-   Decomposition Tree: Medical Condition Breakdown by Gender, Condition, Age, Blood Type
-   Stacked Bar Chart: Admission Type by Hospital
-   Bar Chart: Hospital Performance and Patient Outcomes

# 🔹 Page 3 -- Hospital & Insurance

-   KPI Cards: Total Patients, Normal Results, Abnormal Results, Inconclusive Results
-   Year Slicer: 2019-2024
-   Stacked Bar Chart: Medication Usage by Medical Condition
-   Bar + Line Combo Chart: Cost & Outcome Analysis by Insurance Provider
-   Line Chart: Patient Admission Trends Over Time (by Medical Condition)
-   Matrix Table: Medication Usage by Hospital with Grand Totals

# 🔍 Key Insights Generated

-   Arthritis is the most common medical condition with 9,207 patients
-   Gender distribution is nearly equal — Male 50.03% vs Female 49.97%
-   Obesity has the highest average billing at $25,859 per patient
-   Asthma patients have the longest average hospital stay at 15.7 days
-   Lipitor is the most prescribed medication with 11,018 prescriptions
-   All 3 admission types are evenly distributed (~18,000 each)
-   Middle-aged patients (41-64) have the highest admission count
-   All 5 insurance providers have equal billing distribution at $0.28bn each
-   All 8 blood types are evenly distributed (~6,800 patients each)
-   Average patient age is ~51.5 years across all conditions

# 💡 Business Value

This dashboard helps healthcare administrators:

-   Monitor patient admission trends over time
-   Identify high-cost medical conditions
-   Optimize medication procurement planning
-   Analyze hospital performance comparisons
-   Track insurance provider cost distribution
-   Improve resource allocation decisions
-   Support data-driven clinical and operational decision-making

# 🚀 How to Use

**Prerequisites:**

-   Python 3.x
-   MySQL Server
-   Power BI Desktop
-   Libraries: pandas, sqlalchemy, mysql-connector-python

**Steps:**

1.  Clone or download this repository
2.  Install required Python libraries:
    `pip install pandas sqlalchemy mysql-connector-python`
3.  Run `healthcare_data_analysis.py` to clean the data
4.  Update MySQL password in `import_to_sql.py` and run it
5.  Open `healthcare_analysis.sql` in MySQL Workbench and execute queries
6.  Open `healthcare_dashboard.pbix` in Power BI Desktop
7.  Use year slicer and navigation buttons to explore the dashboard



# 👨‍💻 Author

Mahammad Rafi Dudekula
GitHub: mahammadrafi13
LinkedIn: linkedin.com/in/mahammadrafi13
Focused on Data Analytics | Business Intelligence | Dashboard Design

# 📌 Future Improvements

-   Add patient readmission prediction using Machine Learning
-   Implement time intelligence for YoY billing comparison
-   Add drill-through pages for individual hospital analysis
-   Publish to Power BI Service for live sharing
-   Connect directly to MySQL database instead of CSV
-   Embed report in portfolio website
