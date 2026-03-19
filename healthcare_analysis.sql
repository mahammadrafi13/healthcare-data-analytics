# ============================================
# 🏥 HEALTHCARE DATA ANALYTICS PROJECT
# Author : Mahammad Rafi Dudekula
# Tool   : MySQL Workbench
# Data   : healthcare_cleaned.csv
# Rows   : 54,966 | Columns : 15
# ============================================

# ============================================
# 📁 SECTION 1 : DATABASE SETUP
# ============================================

# Create a new database
CREATE DATABASE healthcare_db;

# Select the database to use
USE healthcare_db;

# Import data using Python (import_to_sql.py)
# Data was imported using SQLAlchemy and Pandas df.to_sql() method
# File used: healthcare_cleaned.csv (54,966 rows, 15 columns)

# ============================================
# 🔍 SECTION 2 : DATA EXPLORATION
# ============================================

# Verify data imported correctly
SELECT COUNT(*) FROM patients;

# Check actual column names and data types
DESCRIBE patients; 

# Check total umber of patients
SELECT COUNT(*) AS Total_Patients FROM patients;

# ============================================
# 📊 SECTION 3 : PATIENT ANALYSIS
# ============================================

# Most Common Medical Conditions
SELECT `Medical Condition`, COUNT(*) 
FROM patients 
GROUP BY `Medical Condition` 
ORDER BY COUNT(*) DESC;

# Gender Distribution of patients
SELECT Gender, COUNT(*) AS Total 
FROM patients 
GROUP BY Gender 
ORDER BY COUNT(*) DESC;

# Average Age per Medical Condition
SELECT `Medical Condition` , ROUND(AVG(age),1) AS Avg_age 
FROM patients 
GROUP BY `Medical Condition` 
ORDER BY COUNT(*);

# Most Common Blood Types
SELECT `Blood Type` , COUNT(*) 
FROM patients 
GROUP BY `Blood Type` 
ORDER BY COUNT(*) DESC;
 
# ============================================
# 💰 SECTION 4 : BILLING ANALYSIS
# ============================================
 
# Hospital with top 10 Highest Billing Amount
SELECT Hospital, ROUND(SUM(`Billing Amount`),2) AS Total_Billing 
FROM patients 
GROUP BY `Hospital` 
ORDER BY Total_Billing DESC LIMIT 10;
 
#Average Billing per Medical Condition
SELECT  `Medical Condition`, ROUND(AVG(`Billing Amount`),2) AS Avg_Billing 
FROM patients 
GROUP BY `Medical Condition` 
ORDER BY Avg_Billing DESC;
 
# ============================================
# 🏨 SECTION 5 : HOSPITAL & TREATMENT ANALYSIS
# ============================================

# Most Used Medications
SELECT Medication , COUNT(*) AS Total 
FROM patients 
GROUP BY Medication 
ORDER BY Total DESC;
 
# Admisssion Type Distribution
SELECT `Admission Type` , COUNT(*) AS Total 
FROM patients 
GROUP BY `Admission Type` 
ORDER BY Total DESC;
 
# Test Result Distribution
SELECT `Test Results`, COUNT(*) AS Total 
FROM patients 
GROUP BY `Test Results` 
ORDER BY Total DESC;
 
# Average Length of Stay per Medical Condition
SELECT `Medical Condition`, ROUND(AVG(DATEDIFF(`Discharge Date`, `Date of Admission`)),1) AS Avg_Stay_Days 
FROM patients 
GROUP BY `Medical Condition` 
ORDER BY Avg_Stay_Days DESC ;

 
 


