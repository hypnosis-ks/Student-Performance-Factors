SELECT 
    CASE 
        WHEN Tutoring_Sessions = 0 THEN 'No Tutoring'
        WHEN Tutoring_Sessions BETWEEN 1 AND 2 THEN '1-2 Sessions'
        WHEN Tutoring_Sessions BETWEEN 3 AND 4 THEN '3-4 Sessions'
        ELSE '5+ Sessions'
    END as tutoring_level,
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score,
    ROUND(AVG(Previous_Scores), 2) as avg_previous_scores,
    ROUND(AVG(Exam_Score) - AVG(Previous_Scores), 2) as score_improvement
FROM spf
GROUP BY tutoring_level
ORDER BY avg_exam_score DESC;