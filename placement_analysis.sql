/* =====================================================================
   CAMPUS PLACEMENT ANALYSIS (PostgreSQL)
   Dataset : Kaggle "Factors Affecting Campus Placement"
             (215 students, 15 columns)
   Table   : placement
   Author  : Tanya Bansal
   ===================================================================== */


/* ---------------------------------------------------------------------
   0. TABLE SETUP
   --------------------------------------------------------------------- */
CREATE TABLE placement (
    sl_no          int,
    gender         text,
    ssc_p          numeric,   -- 10th grade %
    ssc_b          text,      -- 10th board
    hsc_p          numeric,   -- 12th grade %
    hsc_b          text,      -- 12th board
    hsc_s          text,      -- 12th stream
    degree_p       numeric,   -- degree %
    degree_t       text,      -- degree type
    workex         text,      -- work experience (Yes/No)
    etest_p        numeric,   -- employability test %
    specialisation text,      -- MBA specialisation
    mba_p          numeric,   -- MBA %
    status         text,      -- Placed / Not Placed
    salary         numeric    -- NULL if not placed
);


/* ---------------------------------------------------------------------
   1. DATA CHECK
   --------------------------------------------------------------------- */
SELECT COUNT(*) AS total_rows
FROM placement;


/* ---------------------------------------------------------------------
   2. OVERALL PLACEMENT RATE
   --------------------------------------------------------------------- */
SELECT COUNT(*) AS total,
       SUM(CASE WHEN status = 'Placed' THEN 1 ELSE 0 END) AS placed,
       ROUND(100.0 * SUM(CASE WHEN status = 'Placed' THEN 1 ELSE 0 END)
             / COUNT(*), 1) AS placed_pct
FROM placement;


/* ---------------------------------------------------------------------
   3. PLACEMENT RATE BY WORK EXPERIENCE
   --------------------------------------------------------------------- */
SELECT workex,
       COUNT(*) AS students,
       ROUND(100.0 * AVG(CASE WHEN status = 'Placed' THEN 1 ELSE 0 END), 1) AS placed_pct
FROM placement
GROUP BY workex;


/* ---------------------------------------------------------------------
   4. PLACEMENT RATE BY GENDER
   --------------------------------------------------------------------- */
SELECT gender,
       COUNT(*) AS students,
       ROUND(100.0 * AVG(CASE WHEN status = 'Placed' THEN 1 ELSE 0 END), 1) AS placed_pct
FROM placement
GROUP BY gender;


/* ---------------------------------------------------------------------
   5. GENDER GAP CONTROLLING FOR WORK EXPERIENCE
   --------------------------------------------------------------------- */
SELECT workex,
       gender,
       COUNT(*) AS students,
       ROUND(100.0 * AVG(CASE WHEN status = 'Placed' THEN 1 ELSE 0 END), 1) AS placed_pct
FROM placement
GROUP BY workex, gender
ORDER BY workex, gender;


/* ---------------------------------------------------------------------
   6. AVERAGE MARKS: PLACED VS NOT PLACED
   --------------------------------------------------------------------- */
SELECT status,
       ROUND(AVG(ssc_p), 1)    AS ssc_10th,
       ROUND(AVG(hsc_p), 1)    AS hsc_12th,
       ROUND(AVG(degree_p), 1) AS degree,
       ROUND(AVG(etest_p), 1)  AS etest,
       ROUND(AVG(mba_p), 1)    AS mba
FROM placement
GROUP BY status;


/* ---------------------------------------------------------------------
   7. SALARY BY SPECIALISATION (MEAN VS MEDIAN)
   --------------------------------------------------------------------- */
SELECT specialisation,
       COUNT(salary) AS placed_students,
       ROUND(AVG(salary)) AS mean_salary,
       PERCENTILE_CONT(0.5) WITHIN GROUP (ORDER BY salary) AS median_salary,
       MAX(salary) AS max_salary
FROM placement
WHERE status = 'Placed'
GROUP BY specialisation;


/* ---------------------------------------------------------------------
   8. TOP 3 SALARIES PER SPECIALISATION
   --------------------------------------------------------------------- */
SELECT *
FROM (
    SELECT specialisation,
           gender,
           salary,
           RANK() OVER (PARTITION BY specialisation ORDER BY salary DESC) AS rnk
    FROM placement
    WHERE status = 'Placed'
) ranked
WHERE rnk <= 3;














   