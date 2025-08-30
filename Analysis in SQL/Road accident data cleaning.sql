-- SQL Project - Data Cleaning

-- I follow a few steps for data cleaning
	-- 1. check for duplicates and remove any
	-- 2. standardize data and fix errors
	-- 3. remove any columns that are not necessary

-- ROAD ACCIDENT ANALYSIS

SELECT *
FROM accidents;

-- checking for duplicates

CREATE TABLE `accidents2` (
  `Time` text,
  `Day_of_week` text,
  `Age_band_of_driver` text,
  `Sex_of_driver` text,
  `Educational_level` text,
  `Vehicle_driver_relation` text,
  `Driving_experience` text,
  `Type_of_vehicle` text,
  `Owner_of_vehicle` text,
  `Service_year_of_vehicle` text,
  `Defect_of_vehicle` text,
  `Area_accident_occured` text,
  `Lanes_or_Medians` text,
  `Road_allignment` text,
  `Types_of_Junction` text,
  `Road_surface_type` text,
  `Road_surface_conditions` text,
  `Light_conditions` text,
  `Weather_conditions` text,
  `Type_of_collision` text,
  `Number_of_vehicles_involved` int DEFAULT NULL,
  `Number_of_casualties` int DEFAULT NULL,
  `Vehicle_movement` text,
  `Casualty_class` text,
  `Sex_of_casualty` text,
  `Age_band_of_casualty` text,
  `Casualty_severity` text,
  `Work_of_casuality` text,
  `Fitness_of_casuality` text,
  `Pedestrian_movement` text,
  `Cause_of_accident` text,
  `Accident_severity` text,
  `row_num` int
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_0900_ai_ci;

select *
from accidents2;

insert into accidents2
select*,
row_number() 
	over(partition by `Time`, Day_of_week, Age_band_of_driver, Sex_of_driver, Educational_level, 
    Vehicle_driver_relation, Driving_experience, Type_of_vehicle, Owner_of_vehicle, 
    Service_year_of_vehicle, Defect_of_vehicle, Area_accident_occured, Lanes_or_Medians, 
    Road_allignment, Types_of_Junction, Road_surface_type, Road_surface_conditions,
    Light_conditions, Weather_conditions, Type_of_collision, Number_of_vehicles_involved, 
    Number_of_casualties, Vehicle_movement, Casualty_class, Sex_of_casualty, 
    Age_band_of_casualty, Casualty_severity, Work_of_casuality, Fitness_of_casuality,
    Pedestrian_movement, Cause_of_accident, Accident_severity) as row_num
from accidents;

select *
from accidents2
where row_num >1;

-- standardize data and fix errors

ALTER TABLE accidents2 MODIFY Time TIME;

select Sex_of_driver
from accidents2
where Sex_of_driver = 'male';

UPDATE accidents2
SET Sex_of_driver = 'Male'
WHERE LOWER(Sex_of_driver) IN ('m', 'male');

select Sex_of_driver
from accidents2
where Sex_of_driver = 'female';

UPDATE accidents2
SET Sex_of_driver = 'Female'
WHERE LOWER(Sex_of_driver) IN ('f', 'female');

select Accident_severity
from accidents2
where Accident_severity = 'Slight Injury';

UPDATE accidents2
SET Accident_severity = 'Slight Injury'
WHERE LOWER(Accident_severity) LIKE '%slight%';

select Accident_severity
from accidents2
where Accident_severity = 'Serious Injury';

UPDATE accidents2
SET Accident_severity = 'Serious Injury'
WHERE LOWER(Accident_severity) LIKE '%serious%';

select Accident_severity
from accidents2
where Accident_severity = 'Fatal Injury';

UPDATE accidents2
SET Accident_severity = 'Fatal Injury'
WHERE LOWER(Accident_severity) LIKE '%fatal%';

-- droping unwanted column

select* 
from accidents2;

ALTER TABLE accidents2
DROP COLUMN row_num,
DROP COLUMN Service_year_of_vehicle,
DROP COLUMN Defect_of_vehicle;

select Service_year_of_vehicle,Defect_of_vehicle
from accidents2;




