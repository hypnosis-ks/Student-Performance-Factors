--sleep pattern and impact on perfomance--
SELECT 
    CASE 
        WHEN Sleep_Hours < 6 THEN '<6 hours (Insufficient)'
        WHEN Sleep_Hours BETWEEN 6 AND 7 THEN '6-7 hours (Below Optimal)'
        WHEN Sleep_Hours BETWEEN 8 AND 9 THEN '8-9 hours (Optimal)'
        ELSE '10+ hours (Excessive)'
    END as sleep_category,
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score,
    ROUND(AVG(Physical_Activity), 2) as avg_physical_activity
FROM spf
GROUP BY sleep_category
ORDER BY avg_exam_score DESC;