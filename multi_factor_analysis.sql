-- Combined Impact: Study Hours & Attendance--
SELECT 
    CASE 
        WHEN Hours_Studied >= 20 THEN 'High Study (20+)'
        WHEN Hours_Studied >= 15 THEN 'Medium Study (15-19)'
        ELSE 'Low Study (<15)'
    END as study_level,
    CASE 
        WHEN Attendance >= 85 THEN 'High Attendance (85+)'
        WHEN Attendance >= 70 THEN 'Medium Attendance (70-84)'
        ELSE 'Low Attendance (<70)'
    END as attendance_level,
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score
FROM spf
GROUP BY study_level, attendance_level
ORDER BY avg_exam_score DESC
LIMIT 10;

-- Parental Involvement + Family Income Impact--
SELECT 
    Parental_Involvement,
    Family_Income,
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score
FROM spf
GROUP BY Parental_Involvement, Family_Income
ORDER BY avg_exam_score DESC;

-- School Type + Teacher Quality Impact--
SELECT 
    School_Type,
    Teacher_Quality,
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score,
    ROUND(MIN(Exam_Score), 2) as min_score,
    ROUND(MAX(Exam_Score), 2) as max_score
FROM spf
GROUP BY School_Type, Teacher_Quality
ORDER BY avg_exam_score DESC;