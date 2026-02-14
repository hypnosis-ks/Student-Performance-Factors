SELECT 
    Distance_from_Home,
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score,
    ROUND(AVG(Sleep_Hours), 2) as avg_sleep_hours,
    ROUND(AVG(Attendance), 2) as avg_attendance
FROM spf
GROUP BY Distance_from_Home
ORDER BY avg_exam_score DESC;
