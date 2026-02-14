-- Comprehensive Gender Comparison--
SELECT 
    Gender,
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score,
    ROUND(AVG(Hours_Studied), 2) as avg_hours_studied,
    ROUND(AVG(Attendance), 2) as avg_attendance
FROM spf
GROUP BY Gender;