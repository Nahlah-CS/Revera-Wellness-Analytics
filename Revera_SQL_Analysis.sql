USE revera_db;
SELECT 
    m.mood,
    ROUND(AVG(dp.steps), 0) AS average_steps
FROM mood m
JOIN daily_progress dp 
    ON m.user_id = dp.user_id 
    AND m.date = dp.date
GROUP BY m.mood
ORDER BY average_steps DESC;

SELECT 
    m.mood,
    ROUND(AVG(dp.calories_burned), 0) AS average_calories_burned
FROM mood m
JOIN daily_progress dp 
    ON m.user_id = dp.user_id 
    AND m.date = dp.date
GROUP BY m.mood
ORDER BY average_calories_burned DESC;

SELECT 
    m.mood,
    COUNT(w.workout_id) AS total_workouts
FROM mood m
LEFT JOIN workouts w
    ON m.mood_id = w.mood_id
GROUP BY m.mood
ORDER BY total_workouts DESC;

SELECT 
    stress_level,
    ROUND(AVG(steps), 0) AS average_steps
FROM daily_progress
GROUP BY stress_level
ORDER BY average_steps DESC;

SELECT 
    stress_level,
    ROUND(AVG(sleep_hours), 2) AS average_sleep_hours
FROM daily_progress
GROUP BY stress_level
ORDER BY stress_level;

SELECT 
    stress_level,
    ROUND(AVG(calories_burned), 0) AS average_calories_burned
FROM daily_progress
GROUP BY stress_level
ORDER BY stress_level;

SELECT 
    ROUND(sleep_hours, 0) AS sleep_hours,
    ROUND(AVG(steps), 0) AS average_steps,
    ROUND(AVG(calories_burned), 0) AS average_calories_burned
FROM daily_progress
GROUP BY ROUND(sleep_hours, 0)
ORDER BY sleep_hours;

SELECT 
    ROUND(sleep_hours, 0) AS sleep_hours,
    ROUND(AVG(stress_level), 2) AS average_stress_level
FROM daily_progress
GROUP BY ROUND(sleep_hours, 0)
ORDER BY sleep_hours;

SELECT 
    mood,
    COUNT(mood_id) AS total_entries,
    ROUND((COUNT(mood_id) * 100.0 / (SELECT COUNT(*) FROM mood)), 2) AS percentage
FROM mood
GROUP BY mood
ORDER BY total_entries DESC;

SELECT 
    w.workout,
    COUNT(w.workout_id) AS total_logged,
    ROUND((COUNT(w.workout_id) * 100.0 / (SELECT COUNT(*) FROM workouts)), 2) AS percentage
FROM workouts w
GROUP BY w.workout
ORDER BY total_logged DESC;

SELECT 
    ROUND(dp.sleep_hours, 0) AS sleep_hours,
    ROUND(AVG(m.calories), 0) AS average_meal_calories
FROM daily_progress dp
JOIN user_meals um
    ON dp.user_id = um.user_id
    AND dp.date = um.date
JOIN meals m
    ON um.meal_id = m.meal_id
GROUP BY ROUND(dp.sleep_hours, 0)
ORDER BY sleep_hours;

SELECT 
    m.mood,
    ROUND(AVG(w.duration_minutes), 1) AS average_duration_minutes
FROM mood m
JOIN workouts w
    ON m.mood_id = w.mood_id
GROUP BY m.mood
ORDER BY average_duration_minutes DESC;

SELECT 
    CASE
        WHEN heart_rate < 70 THEN 'Low'
        WHEN heart_rate BETWEEN 70 AND 90 THEN 'Normal'
        ELSE 'High'
    END AS heart_rate_group,
    ROUND(AVG(heart_rate), 0) AS average_heart_rate,
    ROUND(AVG(steps), 0) AS average_steps,
    ROUND(AVG(calories_burned), 0) AS average_calories_burned
FROM daily_progress
GROUP BY heart_rate_group
ORDER BY average_heart_rate;

SELECT 
    date,
    ROUND(AVG(steps), 0) AS average_steps,
    ROUND(AVG(calories_burned), 0) AS average_calories_burned
FROM daily_progress
GROUP BY date
ORDER BY date;

SELECT 
    DATE_FORMAT(date, '%Y-%m') AS month,
    ROUND(AVG(steps), 0) AS average_steps,
    ROUND(AVG(calories_burned), 0) AS average_calories_burned
FROM daily_progress
GROUP BY DATE_FORMAT(date, '%Y-%m')
ORDER BY month;

SELECT 
    m.meal_name,
    COUNT(um.meal_id) AS times_selected
FROM user_meals um
JOIN meals m
    ON um.meal_id = m.meal_id
GROUP BY m.meal_name
ORDER BY times_selected DESC
LIMIT 10;

SELECT 
    workout,
    COUNT(*) AS workout_count
FROM workouts
GROUP BY workout
ORDER BY workout_count DESC
LIMIT 10;

SELECT 
    dp.user_id,
    dp.date,
    SUM(m.calories) AS calories_intake,
    dp.calories_burned
FROM daily_progress dp
JOIN user_meals um
    ON dp.user_id = um.user_id
    AND dp.date = um.date
JOIN meals m
    ON um.meal_id = m.meal_id
GROUP BY 
    dp.user_id,
    dp.date,
    dp.calories_burned
ORDER BY dp.date;

SELECT 
    ROUND(AVG(daily_intake.total_intake), 0) AS average_daily_calories_intake,
    ROUND(AVG(dp.calories_burned), 0) AS average_daily_calories_burned
FROM daily_progress dp
JOIN (
    SELECT 
        user_id, 
        date, 
        SUM(m.calories) AS total_intake
    FROM user_meals um
    JOIN meals m ON um.meal_id = m.meal_id
    GROUP BY user_id, date
) daily_intake 
    ON dp.user_id = daily_intake.user_id 
    AND dp.date = daily_intake.date;
    
SELECT 
    user_id,
    COUNT(*) AS total_workouts
FROM workouts
GROUP BY user_id
ORDER BY total_workouts DESC
LIMIT 10;

SELECT 
    m.meal_type,
    COUNT(*) AS selection_count
FROM user_meals um
JOIN meals m
    ON um.meal_id = m.meal_id
GROUP BY m.meal_type
ORDER BY selection_count DESC;

SELECT 
    ROUND(AVG(duration_minutes), 1) AS average_workout_duration_minutes
FROM workouts;

SELECT
    (SELECT COUNT(*) FROM users) AS total_users,
    (SELECT COUNT(*) FROM workouts) AS total_workouts,
    (SELECT COUNT(*) FROM user_meals) AS total_meals_logged,
    (SELECT ROUND(AVG(steps), 0) FROM daily_progress) AS average_daily_steps,
    (SELECT ROUND(AVG(sleep_hours), 1) FROM daily_progress) AS average_sleep_hours,
    (SELECT ROUND(AVG(calories_burned), 0) FROM daily_progress) AS average_calories_burned;
    
    USE revera_db;

SELECT 
    m.mood,
    COUNT(m.mood_id) AS total_logs,
    ROUND(AVG(dp.steps), 0) AS average_steps,
    ROUND(AVG(dp.calories_burned), 0) AS average_calories_burned
FROM mood m
JOIN daily_progress dp 
    ON m.user_id = dp.user_id 
    AND m.date = dp.date
GROUP BY m.mood
ORDER BY average_steps DESC;

SELECT 
    stress_level,
    ROUND(AVG(steps), 0) AS average_steps
FROM daily_progress
GROUP BY stress_level
ORDER BY average_steps DESC;

SELECT 
    stress_level,
    ROUND(AVG(sleep_hours), 2) AS average_sleep_hours
FROM daily_progress
GROUP BY stress_level
ORDER BY stress_level;

USE revera_db;

SELECT 
    stress_level,
    ROUND(AVG(calories_burned), 0) AS average_calories_burned
FROM daily_progress
GROUP BY stress_level
ORDER BY stress_level;


SELECT 
    CASE 
        WHEN dp.sleep_hours < 6 THEN 'Less than 6 hours'
        WHEN dp.sleep_hours BETWEEN 6 AND 8 THEN '6 to 8 hours'
        ELSE 'More than 8 hours'
    END AS sleep_group,
    ROUND(AVG(daily_intake.total_calories), 0) AS average_calories_intake
FROM daily_progress dp
JOIN (
    SELECT 
        um.user_id,
        um.date,
        SUM(m.calories) AS total_calories
    FROM user_meals um
    JOIN meals m 
        ON um.meal_id = m.meal_id
    GROUP BY um.user_id, um.date
) daily_intake
    ON dp.user_id = daily_intake.user_id
    AND dp.date = daily_intake.date
GROUP BY sleep_group
ORDER BY average_calories_intake DESC;


SELECT 
    m.mood,
    w.workout,
    COUNT(*) AS workout_count
FROM mood m
JOIN workouts w 
    ON m.mood_id = w.mood_id
GROUP BY m.mood, w.workout
ORDER BY m.mood, workout_count DESC;

USE revera_db;

WITH workout_counts AS (
    SELECT 
        m.mood,
        w.workout,
        COUNT(*) AS workout_count,
        ROW_NUMBER() OVER (
            PARTITION BY m.mood 
            ORDER BY COUNT(*) DESC
        ) AS rn
    FROM mood m
    JOIN workouts w 
        ON m.mood_id = w.mood_id
    GROUP BY m.mood, w.workout
)
SELECT 
    mood,
    workout,
    workout_count
FROM workout_counts
WHERE rn = 1
ORDER BY mood;