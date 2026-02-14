-- Top 5 Best Factor Combinations--
SELECT 
    Parental_Involvement,
    Teacher_Quality,
    Motivation_Level,
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score
FROM spf
GROUP BY Parental_Involvement, Teacher_Quality, Motivation_Level
HAVING COUNT(*) >= 10
ORDER BY avg_exam_score DESC
LIMIT 5;


-- Bottom 5 Worst Factor Combinations--
SELECT 
    Parental_Involvement,
    Teacher_Quality,
    Motivation_Level,
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score
FROM spf
GROUP BY Parental_Involvement, Teacher_Quality, Motivation_Level
HAVING COUNT(*) >= 10
ORDER BY avg_exam_score ASC
LIMIT 5;