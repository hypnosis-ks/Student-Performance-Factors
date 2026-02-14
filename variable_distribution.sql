--Parental Involvement distribution--
SELECT Parental_Involvement, 
       COUNT(*) as count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM spf), 2) as percentage
FROM spf
GROUP BY Parental_Involvement
ORDER BY count DESC;

--Access to Resources distribution--
SELECT Access_to_Resources, 
       COUNT(*) as count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM spf), 2) as percentage
FROM spf
GROUP BY Access_to_Resources
ORDER BY count DESC;

--Extracurricular Activities distribution--
SELECT Extracurricular_Activities, 
       COUNT(*) as count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM spf), 2) as percentage
FROM spf
GROUP BY Extracurricular_Activities
ORDER BY count DESC;

--Motivation Level distribution--
SELECT Motivation_Level, 
       COUNT(*) as count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM spf), 2) as percentage
FROM spf
GROUP BY Motivation_Level
ORDER BY count DESC;

--Internet Access distribution--
SELECT Internet_Access, 
       COUNT(*) as count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM spf), 2) as percentage
FROM spf
GROUP BY Internet_Access
ORDER BY count DESC;

--Family Income distribution--
SELECT Family_Income, 
       COUNT(*) as count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM spf), 2) as percentage
FROM spf
GROUP BY Family_Income
ORDER BY count DESC;

--Teacher Quality distribution--
SELECT Teacher_Quality, 
       COUNT(*) as count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM spf), 2) as percentage
FROM spf
GROUP BY Teacher_Quality
ORDER BY count DESC;

--School Type distribution--
SELECT School_Type, 
       COUNT(*) as count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM spf), 2) as percentage
FROM spf
GROUP BY School_Type
ORDER BY count DESC;

--Peer Influence distribution--
SELECT Peer_Influence, 
       COUNT(*) as count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM spf), 2) as percentage
FROM spf
GROUP BY Peer_Influence
ORDER BY count DESC;

--Learning Disabilities distribution--
SELECT Learning_Disabilities, 
       COUNT(*) as count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM spf), 2) as percentage
FROM spf
GROUP BY Learning_Disabilities
ORDER BY count DESC;

--Parental Education Level distribution--
SELECT Parental_Education_Level, 
       COUNT(*) as count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM spf), 2) as percentage
FROM spf
GROUP BY Parental_Education_Level
ORDER BY count DESC;

--Distance From Home distribution--
SELECT Distance_from_Home, 
       COUNT(*) as count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM spf), 2) as percentage
FROM spf
GROUP BY Distance_from_Home
ORDER BY count DESC;

--Gender distribution--
SELECT Gender, 
       COUNT(*) as count,
       ROUND(COUNT(*) * 100.0 / (SELECT COUNT(*) FROM spf), 2) as percentage
FROM spf
GROUP BY Gender
ORDER BY count DESC;