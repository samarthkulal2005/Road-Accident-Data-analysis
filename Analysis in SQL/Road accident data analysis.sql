-- Data analysis project 
-- effective analysis of road accidents


SELECT *
FROM accidents2;

-- Total number of accidents

SELECT COUNT(*) AS total_accidents
FROM accidents2;

-- which gender drivers have higher accident involvement?

SELECT Sex_of_driver, COUNT(*) AS Accidents
FROM accidents2
GROUP BY Sex_of_driver;

-- On which days do accidents occur the most?

SELECT Day_of_week, COUNT(*) AS Accidents
FROM accidents2
GROUP BY Day_of_week
ORDER BY Accidents DESC;

-- Which vehicles are most involved in accidents?

SELECT Type_of_vehicle, COUNT(*) AS Accidents
FROM accidents2
GROUP BY Type_of_vehicle
ORDER BY Accidents DESC;

-- What is the severity distribution of accidents?

SELECT Accident_severity, COUNT(*) AS accidents
FROM accidents2
GROUP BY Accident_severity;

-- What are the top 5 causes of accidents?

SELECT Cause_of_accident, COUNT(*) AS accidents
FROM accidents2
GROUP BY Cause_of_accident
ORDER BY accidents DESC
LIMIT 5;

-- Which driver age groups are most accident-prone?

SELECT Age_band_of_driver, COUNT(*) AS accidents
FROM accidents2
GROUP BY Age_band_of_driver
ORDER BY accidents DESC;

-- Does driving experience reduce accident risk?

SELECT Driving_experience, COUNT(*) AS accidents
FROM accidents2
GROUP BY Driving_experience
ORDER BY accidents DESC;

-- Which vehicles are more likely to cause severe accidents?

SELECT Type_of_vehicle, Accident_severity, COUNT(*) AS accidents
FROM accidents2
GROUP BY Type_of_vehicle, Accident_severity
ORDER BY Type_of_vehicle, accidents DESC;

-- Do male and female drivers experience accidents of different severities?

SELECT Sex_of_driver, Accident_severity, COUNT(*) AS accidents
FROM accidents2
GROUP BY Sex_of_driver, Accident_severity
ORDER BY Sex_of_driver;

-- Which type of vehicle movement is most accident-prone?

SELECT Vehicle_movement, COUNT(*) AS accidents
FROM accidents2
GROUP BY Vehicle_movement
ORDER BY accidents DESC;

-- Weekly accident distribution by gender

SELECT Day_of_week, Sex_of_driver, COUNT(*) AS accidents
FROM accidents2
GROUP BY Day_of_week, Sex_of_driver
ORDER BY Day_of_week, accidents DESC;

-- Which vehicle types are riskiest on the road?
SELECT 
    CASE 
        WHEN Type_of_vehicle IN ('Motorcycle', 'Scooter') THEN 'Two-Wheeler'
        WHEN Type_of_vehicle IN ('Car', 'Van', 'Taxi') THEN 'Private Vehicle'
        WHEN Type_of_vehicle IN ('Bus', 'Truck', 'Lorry') THEN 'Heavy Vehicle'
        ELSE 'Other'
    END AS Vehicle_Category,
    Accident_severity,COUNT(*) AS total
FROM accidents2
GROUP BY Vehicle_Category, Accident_severity
ORDER BY total DESC;



-- Do weekends see more severe accidents compared to weekdays?

SELECT 
    CASE 
        WHEN Day_of_week IN ('Saturday', 'Sunday') THEN 'Weekend'
        ELSE 'Weekday'
    END AS Day_Type,
    Accident_severity,COUNT(*) AS total
FROM accidents2
GROUP BY Day_Type, Accident_severity
ORDER BY total DESC;


-- Which driver age groups are most prone to different accident severities??

WITH age_severity AS (
    SELECT Age_band_of_driver, Accident_severity, COUNT(*) AS total
    FROM accidents2
    GROUP BY Age_band_of_driver, Accident_severity
)
SELECT Age_band_of_driver, Accident_severity, total
FROM age_severity
ORDER BY Age_band_of_driver, total DESC;

-- which are the Most Dangerous Vehicle Types

WITH vehicle_severity AS (
    SELECT Type_of_vehicle, COUNT(*) AS severe_cases
    FROM accidents2
    WHERE Accident_severity = 'Serious Injury'
    GROUP BY Type_of_vehicle
)
SELECT Type_of_vehicle, severe_cases
FROM vehicle_severity
ORDER BY severe_cases DESC
LIMIT 10;







