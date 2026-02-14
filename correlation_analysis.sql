--Hours_Studied--
SELECT 
    ROUND(AVG(CASE WHEN Hours_Studied > (SELECT AVG(Hours_Studied) FROM spf) 
              THEN Exam_Score END), 2) as avg_score_above_mean,
    ROUND(AVG(CASE WHEN Hours_Studied <= (SELECT AVG(Hours_Studied) FROM spf) 
              THEN Exam_Score END), 2) as avg_score_below_mean
FROM spf;

-- Attendance correlation analysis--
SELECT 
    ROUND(AVG(CASE WHEN Attendance > (SELECT AVG(Attendance) FROM spf) 
              THEN Exam_Score END), 2) as avg_score_above_mean,
    ROUND(AVG(CASE WHEN Attendance <= (SELECT AVG(Attendance) FROM spf) 
              THEN Exam_Score END), 2) as avg_score_below_mean
FROM spf;

-- Sleep_Hours correlation analysis--
SELECT 
    ROUND(AVG(CASE WHEN Sleep_Hours > (SELECT AVG(Sleep_Hours) FROM spf) 
              THEN Exam_Score END), 2) as avg_score_above_mean,
    ROUND(AVG(CASE WHEN Sleep_Hours <= (SELECT AVG(Sleep_Hours) FROM spf) 
              THEN Exam_Score END), 2) as avg_score_below_mean
FROM spf;

-- Previous_Scores correlation analysis--
SELECT 
    ROUND(AVG(CASE WHEN Previous_Scores > (SELECT AVG(Previous_Scores) FROM spf) 
              THEN Exam_Score END), 2) as avg_score_above_mean,
    ROUND(AVG(CASE WHEN Previous_Scores <= (SELECT AVG(Previous_Scores) FROM spf) 
              THEN Exam_Score END), 2) as avg_score_below_mean
FROM spf;

-- Tutoring_Sessions correlation analysis--
SELECT 
    ROUND(AVG(CASE WHEN Tutoring_Sessions > (SELECT AVG(Tutoring_Sessions) FROM spf) 
              THEN Exam_Score END), 2) as avg_score_above_mean,
    ROUND(AVG(CASE WHEN Tutoring_Sessions <= (SELECT AVG(Tutoring_Sessions) FROM spf) 
              THEN Exam_Score END), 2) as avg_score_below_mean
FROM spf;

-- Physical_Activity correlation analysis--
SELECT 
    ROUND(AVG(CASE WHEN Physical_Activity > (SELECT AVG(Physical_Activity) FROM spf) 
              THEN Exam_Score END), 2) as avg_score_above_mean,
    ROUND(AVG(CASE WHEN Physical_Activity <= (SELECT AVG(Physical_Activity) FROM spf) 
              THEN Exam_Score END), 2) as avg_score_below_mean
FROM spf;