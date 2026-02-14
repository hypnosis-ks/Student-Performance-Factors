

# Student Performance Factors Analysis 

A comprehensive exploratory data analysis (EDA) of student performance factors using SQL to identify key drivers of academic success. This project analyzes 6,378 student records across 20 variables to uncover actionable insights for educational intervention and policy-making.

## 📊 Dataset Overview

### Dataset Characteristics

- **Total Records:** 6,378 students
- **Total Features:** 20 variables (7 numerical, 13 categorical)
- **Target Variable:** Exam_Score (Range: 55-101, Mean: 67.24, SD: 3.89)
- **Data Quality:** 
  - Missing values: <1.5% (minimal)
  - Duplicates: 313 rows (4.7%)
  - Outliers: <2% in most variables

# Project Highlights

- 6,378 students analyzed across 20 performance factors
- 19 comprehensive SQL query categories covering all aspects of the data
- Data-driven insights revealing that attendance (correlation: 0.58) is the #1 predictor of success
- 9.37 point improvement potential when combining high study hours with high attendance
- Actionable recommendations for students, parents, schools, and policymakers


### Top Insights

1. **Attendance is King** 
   - Strongest predictor with 0.58 correlation
   - 3.86 point difference between high (85+%) and low (<70%) attendance
   - More impactful than any other single factor

2. **Study Hours + Attendance = Success Formula** 
   - Combined effect creates **9.37 point difference** (14% improvement)
   - High study (20+ hrs) + High attendance (85+%): **70.96 avg score**
   - Low study (<15 hrs) + Low attendance (<70%): **61.59 avg score**

3. **Socioeconomic Inequality is Real** 
   - Resource access impact: **1.89 points**
   - Parental involvement impact: **1.73 points**
   - Combined high parental involvement + resources: **2.63 point advantage**

4. **Surprising Findings** 
   - School type (Private vs Public): Only **0.08 point difference** (negligible!)
   - Sleep hours: **-0.017 correlation** (essentially zero impact)
   - Physical activity: Only **0.13 point impact**
   - Gender: **0.01 point difference** (virtually identical performance)
   - Extracurricular activities: Only **0.51 point impact**

5. **What Actually Matters** 
   - **Behavioral factors** (attendance, study habits) > Structural factors (school type, sleep)
   - **Teacher quality** matters more than school type
   - **Previous poor performance is NOT destiny** - students can improve significantly



### Score Distribution

| Range | Category | Count | Percentage |
|-------|----------|-------|------------|
| < 60 | Failing | 68 | 1.03% |
| 60-69 | Pass | 4,914 | 74.38% |
| 70-79 | Good | 1,577 | 23.87% |
| 80-89 | Very Good | 26 | 0.39% |
| 90-100 | Excellent | 22 | 0.33% |

### Tools & Libraries
SQL

### Running the Full EDA

```sql
-- Import CSV to MySQL
LOAD DATA INFILE 'spf.csv'
INTO TABLE student_performance
FIELDS TERMINATED BY ','
ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;