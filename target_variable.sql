--Overall Exam Score statistics--
SELECT 
    COUNT(*) as total_students,
    ROUND(AVG(Exam_Score), 2) as avg_score,
    ROUND(MIN(Exam_Score), 2) as min_score,
    ROUND(MAX(Exam_Score), 2) as max_score
FROM spf;

--Score distribution by perfomance ranges--
SELECT 
    CASE 
        WHEN Exam_Score < 60 THEN 'Below 60 (Failing)'
        WHEN Exam_Score BETWEEN 60 AND 69 THEN '60-69 (Pass)'
        WHEN Exam_Score BETWEEN 70 AND 79 THEN '70-79 (Good)'
        WHEN Exam_Score BETWEEN 80 AND 89 THEN '80-89 (Very Good)'
        ELSE '90-100 (Excellent)'
    END as score_range,
    COUNT(*) as count,
    ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM spf), 2) as percentage
FROM spf
GROUP BY score_range
ORDER BY MIN(Exam_Score);