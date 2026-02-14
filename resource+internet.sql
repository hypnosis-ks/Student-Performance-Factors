SELECT 
    Access_to_Resources,
    Internet_Access,
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score
FROM spf
GROUP BY Access_to_Resources, Internet_Access
ORDER BY avg_exam_score DESC;