-- High Performers (Score >= 75) - Average Characteristics--
SELECT 
    ROUND(AVG(Hours_Studied), 2) as avg_study_hours,
    ROUND(AVG(Attendance), 2) as avg_attendance,
    ROUND(AVG(Sleep_Hours), 2) as avg_sleep,
    ROUND(AVG(Tutoring_Sessions), 2) as avg_tutoring,
    ROUND(AVG(Previous_Scores), 2) as avg_previous
FROM spf
WHERE Exam_Score >= 75;

-- Low Performers (Score < 60) - Average Characteristics--
SELECT 
    ROUND(AVG(Hours_Studied), 2) as avg_study_hours,
    ROUND(AVG(Attendance), 2) as avg_attendance,
    ROUND(AVG(Sleep_Hours), 2) as avg_sleep,
    ROUND(AVG(Tutoring_Sessions), 2) as avg_tutoring,
    ROUND(AVG(Previous_Scores), 2) as avg_previous
FROM spf
WHERE Exam_Score < 60;