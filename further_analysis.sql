--students who improved significantly despite low previous scores--
SELECT 
    Hours_Studied,
    Attendance,
    Previous_Scores,
    Exam_Score,
    (Exam_Score - Previous_Scores) as improvement,
    Parental_Involvement,
    Tutoring_Sessions
FROM spf
WHERE Previous_Scores < 70 AND Exam_Score >= 75
ORDER BY improvement DESC
LIMIT 20;

-- Identify at-risk students (low attendance and low study hours)--
SELECT 
    Gender,
    Hours_Studied,
    Attendance,
    Exam_Score,
    Parental_Involvement,
    Access_to_Resources,
    Learning_Disabilities
FROM spf
WHERE Hours_Studied < 15 AND Attendance < 70
ORDER BY Exam_Score ASC
LIMIT 50;

--optimal study-life balance--
SELECT 
    CASE 
        WHEN Hours_Studied < 15 THEN 'Low'
        WHEN Hours_Studied BETWEEN 15 AND 25 THEN 'Moderate'
        ELSE 'High'
    END as study_intensity,
    CASE 
        WHEN Sleep_Hours < 7 THEN 'Low Sleep'
        WHEN Sleep_Hours BETWEEN 7 AND 8 THEN 'Optimal Sleep'
        ELSE 'High Sleep'
    END as sleep_category,
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score
FROM spf
GROUP BY study_intensity, sleep_category
ORDER BY avg_exam_score DESC;

-- Correlation between attendance and different score ranges--
SELECT 
    CASE 
        WHEN Attendance < 70 THEN 'Poor (<70%)'
        WHEN Attendance BETWEEN 70 AND 79 THEN 'Fair (70-79%)'
        WHEN Attendance BETWEEN 80 AND 89 THEN 'Good (80-89%)'
        ELSE 'Excellent (90%+)'
    END as attendance_category,
    COUNT(*) as total_students,
    SUM(CASE WHEN Exam_Score < 60 THEN 1 ELSE 0 END) as failing,
    SUM(CASE WHEN Exam_Score BETWEEN 60 AND 69 THEN 1 ELSE 0 END) as passing,
    SUM(CASE WHEN Exam_Score >= 70 THEN 1 ELSE 0 END) as good_or_better,
    ROUND(AVG(Exam_Score), 2) as avg_score
FROM spf
GROUP BY attendance_category
ORDER BY avg_score DESC;

-- Effect of multiple support systems--
SELECT 
    CASE WHEN Parental_Involvement = 'High' THEN 1 ELSE 0 END +
    CASE WHEN Access_to_Resources = 'High' THEN 1 ELSE 0 END +
    CASE WHEN Teacher_Quality = 'High' THEN 1 ELSE 0 END +
    CASE WHEN Tutoring_Sessions >= 2 THEN 1 ELSE 0 END as support_systems_count,
    COUNT(*) as student_count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score,
    ROUND(MIN(Exam_Score), 2) as min_score,
    ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY support_systems_count
ORDER BY support_systems_count DESC;

-- Students with all positive factors--
SELECT COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_score
FROM spf
WHERE Hours_Studied >= 20
  AND Attendance >= 85
  AND Parental_Involvement = 'High'
  AND Access_to_Resources = 'High'
  AND Motivation_Level = 'High'
  AND Peer_Influence = 'Positive';

-- Students with all negative factors--
SELECT COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_score
FROM spf
WHERE Hours_Studied < 15
  AND Attendance < 70
  AND Parental_Involvement = 'Low'
  AND Access_to_Resources = 'Low'
  AND Motivation_Level = 'Low'
  AND Peer_Influence = 'Negative';