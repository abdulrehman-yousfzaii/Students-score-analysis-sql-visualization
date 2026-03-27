-- create database score_analysis;

-- select * from score_analysis.your_table_namegender

SELECT gender, 
       AVG(math_score) AS avg_math, 
       AVG(reading_score) AS avg_reading, 
       AVG(writing_score) AS avg_writing
FROM score_analysis.score_analysis
GROUP BY gender;



SELECT parental_level_of_education, 
       AVG(math_score) AS avg_math, 
       AVG(reading_score) AS avg_reading, 
       AVG(writing_score) AS avg_writing
FROM score_analysis.score_analysis
GROUP BY parental_level_of_education;



SELECT gender, race_ethnicity, math_score, reading_score, writing_score
FROM score_analysis.score_analysis
WHERE math_score < 40 OR reading_score < 40 OR writing_score < 40;


SELECT  gender, race_ethnicity, 
       (math_score + reading_score + writing_score) AS total_score
FROM score_analysis.score_analysis
ORDER BY total_score desc
LIMIT 30;
 
 
 
SELECT parental_level_of_education as avg_scores_by_parent,
       AVG(math_score) AS avg_math,
       AVG(reading_score) AS avg_reading,
       AVG(writing_score) AS avg_writing
FROM score_analysis.score_analysis
GROUP BY parental_level_of_education;



CREATE VIEW StudentScores AS
SELECT 
    gender,
    race_ethnicity,
    parental_level_of_education,
    lunch,
    test_preparation_course,
    'Math' AS Subject,
    math_score AS Score
FROM score_analysis.score_analysis

UNION ALL

SELECT 
    gender,
     race_ethnicity,
    parental_level_of_education,
    lunch,
    test_preparation_course,
    'Reading' AS Subject,
    reading_score AS Score
FROM score_analysis.score_analysis

UNION ALL

SELECT 
    gender,
     race_ethnicity,
    parental_level_of_education,
    lunch,
    test_preparation_course,
    'Writing' AS Subject,
    writing_score AS Score
FROM score_analysis.score_analysis;