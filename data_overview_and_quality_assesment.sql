select *
FROM spf
limit 5;

--check for duolicates--
SELECT COUNT(*) as duplicate_count
FROM (
    SELECT Hours_Studied, Attendance, Exam_Score, COUNT(*) as cnt
    FROM spf
    GROUP BY Hours_Studied, Attendance, Exam_Score, Parental_Involvement, 
             Access_to_Resources, Extracurricular_Activities
    HAVING COUNT(*) > 1
) as duplicates;

CREATE TABLE spf_backup AS
SELECT * FROM spf;


--removing blanks from the dataset--
SELECT
SUM(Parental_Involvement IS NULL OR TRIM(Parental_Involvement) = '') AS parental_blank,
SUM(Access_to_Resources IS NULL OR TRIM(Access_to_Resources) = '') AS resources_blank,
SUM(Extracurricular_Activities IS NULL OR TRIM(Extracurricular_Activities) = '') AS activities_blank,
SUM(Motivation_Level IS NULL OR TRIM(Motivation_Level) = '') AS motivation_blank,
SUM(Internet_Access IS NULL OR TRIM(Internet_Access) = '') AS internet_blank,
SUM(Family_Income IS NULL OR TRIM(Family_Income) = '') AS income_blank,
SUM(Teacher_Quality IS NULL OR TRIM(Teacher_Quality) = '') AS teacher_blank,
SUM(School_Type IS NULL OR TRIM(School_Type) = '') AS school_blank,
SUM(Peer_Influence IS NULL OR TRIM(Peer_Influence) = '') AS peer_blank,
SUM(Learning_Disabilities IS NULL OR TRIM(Learning_Disabilities) = '') AS disability_blank,
SUM(Parental_Education_Level IS NULL OR TRIM(Parental_Education_Level) = '') AS parent_edu_blank,
SUM(Distance_from_Home IS NULL OR TRIM(Distance_from_Home) = '') AS distance_blank,
SUM(Gender IS NULL OR TRIM(Gender) = '') AS gender_blank
FROM spf;


--delete the blanks--
DELETE FROM spf
WHERE
Teacher_Quality IS NULL
OR TRIM(Teacher_Quality) = ''
OR Parental_Education_Level IS NULL
OR TRIM(Parental_Education_Level) = ''
OR Distance_from_Home IS NULL
OR TRIM(Distance_from_Home) = '';


