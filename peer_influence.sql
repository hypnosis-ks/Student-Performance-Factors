SELECT 
    Peer_Influence,
    Motivation_Level,
    COUNT(*) as count,
    ROUND(AVG(Exam_Score), 2) as avg_exam_score
FROM spf
GROUP BY Peer_Influence, Motivation_Level
ORDER BY avg_exam_score DESC;