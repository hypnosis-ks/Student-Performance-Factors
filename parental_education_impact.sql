SELECT 
    Parental_Education_Level,
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score,
    ROUND(AVG(Hours_Studied), 2) as avg_study_hours
FROM spf
GROUP BY Parental_Education_Level
ORDER BY avg_exam_score DESC;