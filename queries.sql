-- 1. Average final grade by number of past failures
SELECT failures,
       COUNT(*) AS students,
       ROUND(AVG(G3), 2) AS avg_final_grade
FROM student
GROUP BY failures
ORDER BY failures;

-- 2. Average final grade by weekly study time (1 = lowest, 4 = highest)
SELECT studytime,
       COUNT(*) AS students,
       ROUND(AVG(G3), 2) AS avg_final_grade
FROM student
GROUP BY studytime
ORDER BY studytime;

-- 3. Pass rate by sex (a grade of 10 or above counts as a pass)
SELECT sex,
       COUNT(*) AS students,
       ROUND(100.0 * SUM(CASE WHEN G3 >= 10 THEN 1 ELSE 0 END) / COUNT(*), 1) AS pass_rate_pct
FROM student
GROUP BY sex;