--Hours_Studied--
SELECT 
    COUNT(*) as count,
    ROUND(AVG(Hours_Studied), 2) as mean,
    ROUND(MIN(Hours_Studied), 2) as min,
    ROUND(MAX(Hours_Studied), 2) as max
FROM spf;

--Attendance--
SELECT 
    COUNT(*) as count,
    ROUND(AVG(Attendance), 2) as mean,
    ROUND(MIN(Attendance), 2) as min,
    ROUND(MAX(Attendance), 2) as max
FROM spf;

--Sleep_Hours--
SELECT 
    COUNT(*) as count,
    ROUND(AVG(Sleep_Hours), 2) as mean,
    ROUND(MIN(Sleep_Hours), 2) as min,
    ROUND(MAX(Sleep_Hours), 2) as max
FROM spf;

--Previous_Score--
SELECT 
    COUNT(*) as count,
    ROUND(AVG(Previous_Scores), 2) as mean,
    ROUND(MIN(Previous_Scores), 2) as min,
    ROUND(MAX(Previous_Scores), 2) as max
FROM spf;

--Tutoring_Sessions--
SELECT 
    COUNT(*) as count,
    ROUND(AVG(Tutoring_Sessions), 2) as mean,
    ROUND(MIN(Tutoring_Sessions), 2) as min,
    ROUND(MAX(Tutoring_Sessions), 2) as max
FROM spf;

--Physical_Activity--
SELECT 
    COUNT(*) as count,
    ROUND(AVG(Physical_Activity), 2) as mean,
    ROUND(MIN(Physical_Activity), 2) as min,
    ROUND(MAX(Physical_Activity), 2) as max
FROM spf;

--Exam_Score--
SELECT 
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as mean,
    ROUND(MIN(Exam_Score), 2) as min,
    ROUND(MAX(Exam_Score), 2) as max
FROM spf;
