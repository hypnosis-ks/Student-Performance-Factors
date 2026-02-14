-- Parental Involvement impact on Exam Scores--
SELECT Parental_Involvement, 
       COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_exam_score,
       ROUND(MIN(Exam_Score), 2) as min_score,
       ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY Parental_Involvement
ORDER BY avg_exam_score DESC;

-- Access to Resources impact on Exam Scores--
SELECT Access_to_Resources, 
       COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_exam_score,
       ROUND(MIN(Exam_Score), 2) as min_score,
       ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY Access_to_Resources
ORDER BY avg_exam_score DESC;

-- Extracurricular Activities impact on Exam Scores--
SELECT Extracurricular_Activities, 
       COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_exam_score,
       ROUND(MIN(Exam_Score), 2) as min_score,
       ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY Extracurricular_Activities
ORDER BY avg_exam_score DESC;

-- Motivation Level impact on Exam Scores--
SELECT Motivation_Level, 
       COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_exam_score,
       ROUND(MIN(Exam_Score), 2) as min_score,
       ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY Motivation_Level
ORDER BY avg_exam_score DESC;

-- Internet Access impact on Exam Scores--
SELECT Internet_Access, 
       COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_exam_score,
       ROUND(MIN(Exam_Score), 2) as min_score,
       ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY Internet_Access
ORDER BY avg_exam_score DESC;

-- Family Income impact on Exam Scores--
SELECT Family_Income, 
       COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_exam_score,
       ROUND(MIN(Exam_Score), 2) as min_score,
       ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY Family_Income
ORDER BY avg_exam_score DESC;

-- Teacher Quality impact on Exam Scores--
SELECT Teacher_Quality, 
       COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_exam_score,
       ROUND(MIN(Exam_Score), 2) as min_score,
       ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY Teacher_Quality
ORDER BY avg_exam_score DESC;

-- School Type impact on Exam Scores--
SELECT School_Type, 
       COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_exam_score,
       ROUND(MIN(Exam_Score), 2) as min_score,
       ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY School_Type
ORDER BY avg_exam_score DESC;

-- Peer Influence impact on Exam Scores--
SELECT Peer_Influence, 
       COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_exam_score,
       ROUND(MIN(Exam_Score), 2) as min_score,
       ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY Peer_Influence
ORDER BY avg_exam_score DESC;

-- Learning Disabilities impact on Exam Scores
SELECT Learning_Disabilities, 
       COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_exam_score,
       ROUND(MIN(Exam_Score), 2) as min_score,
       ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY Learning_Disabilities
ORDER BY avg_exam_score DESC;

-- Parental Education Level impact on Exam Scores
SELECT Parental_Education_Level, 
       COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_exam_score,
       ROUND(MIN(Exam_Score), 2) as min_score,
       ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY Parental_Education_Level
ORDER BY avg_exam_score DESC;

-- Distance from Home impact on Exam Scores
SELECT Distance_from_Home, 
       COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_exam_score,
       ROUND(MIN(Exam_Score), 2) as min_score,
       ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY Distance_from_Home
ORDER BY avg_exam_score DESC;

-- Gender impact on Exam Scores
SELECT Gender, 
       COUNT(*) as count,
       ROUND(AVG(Exam_Score), 2) as avg_exam_score,
       ROUND(MIN(Exam_Score), 2) as min_score,
       ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY Gender
ORDER BY avg_exam_score DESC;