SELECT 
    Learning_Disabilities,
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score,
    ROUND(AVG(Tutoring_Sessions), 2) as avg_tutoring,
    ROUND(AVG(Hours_Studied), 2) as avg_study_hours
FROM spf
GROUP BY Learning_Disabilities;