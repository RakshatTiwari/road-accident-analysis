SELECT * FROM road_accident

/* CY Casualties */
SELECT SUM(number_of_casualties) AS CY_Casualties
FROM road_accident
WHERE YEAR(accident_date) = 2022

/* CY Accidents */
SELECT COUNT(DISTINCT accident_index) AS CY_Accidents
FROM road_accident
WHERE YEAR(accident_date) = 2022

/* Average Casualties per Accident */
SELECT
    CAST(
        AVG(CAST(number_of_casualties AS DECIMAL(10,2)))
        AS DECIMAL(10,2)
    ) AS Average_Casualties_Per_Accident
FROM road_accident
WHERE YEAR(accident_date) = 2022

/* CY Fatal Casualties */
SELECT SUM(number_of_casualties) AS CY_Fatal_Casualties
FROM road_accident
WHERE YEAR(accident_date) = 2022 AND accident_severity = 'Fatal'

/* CY Serious Casualties */
SELECT SUM(number_of_casualties) AS CY_Serious_Casualties
FROM road_accident
WHERE YEAR(accident_date) = 2022 AND accident_severity = 'Serious'

/* CY Slight Casualties */
SELECT SUM(number_of_casualties) AS CY_Slight_Casualties
FROM road_accident
WHERE YEAR(accident_date) = 2022 AND accident_severity = 'Slight'

/* Vehicle-wise Casualties */
SELECT 
    CASE 
        WHEN vehicle_type IN ('Car', 'Taxi/Private hire car') 
            THEN 'Cars' 
        WHEN vehicle_type IN ( 
            'Motorcycle 50cc and under', 
            'Motorcycle 125cc and under', 
            'Motorcycle over 125cc and up to 500cc', 
            'Motorcycle over 500cc', 
            'Pedal cycle' 
        ) 
            THEN '2 Wheelers' 
        WHEN vehicle_type = 'Agricultural vehicle' 
            THEN 'Agricultural' 
        WHEN vehicle_type IN ( 
            'Bus or coach (17 or more pass seats)', 
            'Minibus (8 - 16 passenger seats)' 
        ) 
            THEN 'Buses' 
        WHEN vehicle_type IN ( 
            'Van / Goods 3.5 tonnes mgw or under', 
            'Goods over 3.5t. and under 7.5t', 
            'Goods 7.5 tonnes mgw and over' 
        ) 
            THEN 'Goods' 
        ELSE 'Other' 
    END AS Vehicle_Category, 
    SUM(number_of_casualties) AS CY_casualties 
FROM road_accident 
GROUP BY 
    CASE 
        WHEN vehicle_type IN ('Car', 'Taxi/Private hire car') 
            THEN 'Cars' 
        WHEN vehicle_type IN ( 
            'Motorcycle 50cc and under', 
            'Motorcycle 125cc and under', 
            'Motorcycle over 125cc and up to 500cc', 
            'Motorcycle over 500cc', 
            'Pedal cycle' 
        ) 
            THEN '2 Wheelers' 
        WHEN vehicle_type = 'Agricultural vehicle' 
            THEN 'Agricultural' 
        WHEN vehicle_type IN ( 
            'Bus or coach (17 or more pass seats)', 
            'Minibus (8 - 16 passenger seats)' 
        ) 
            THEN 'Buses' 
        WHEN vehicle_type IN ( 
            'Van / Goods 3.5 tonnes mgw or under', 
            'Goods over 3.5t. and under 7.5t', 
            'Goods 7.5 tonnes mgw and over' 
        ) 
            THEN 'Goods' 
        ELSE 'Other' 
    END

/* CY vs PY Casualties Monthly Trend */
SELECT 
   DATENAME(MONTH, accident_date) AS Month, 
   SUM(CASE 
           WHEN YEAR(accident_date) = 2022 
           THEN number_of_casualties 
           ELSE 0 
       END) AS CY_Casualties, 
   SUM(CASE 
           WHEN YEAR(accident_date) = 2021 
           THEN number_of_casualties 
           ELSE 0 
       END) AS PY_Casualties 
FROM road_accident 
WHERE YEAR(accident_date) IN (2021, 2022) 
GROUP BY 
   MONTH(accident_date), 
   DATENAME(MONTH, accident_date) 
ORDER BY 
   MONTH(accident_date)

/* Casualties by Road Type */
SELECT
    road_type AS Road_Type,
    SUM(number_of_casualties) AS CY_Casualties
FROM road_accident
WHERE YEAR(accident_date) = 2022
GROUP BY road_type
ORDER BY CY_Casualties DESC

/* Casualties by Area Type */
SELECT
    urban_or_rural_area AS Area_Type,
    SUM(number_of_casualties) AS CY_Casualties,
    CAST(
        SUM(number_of_casualties) * 100.0 /
        SUM(SUM(number_of_casualties)) OVER ()
    AS DECIMAL(5,2)) AS CY_Casualties_Percentage
FROM road_accident
WHERE YEAR(accident_date) = 2022
GROUP BY urban_or_rural_area
ORDER BY CY_Casualties_Percentage DESC

/* Casualties by Light Conditions */
SELECT
    CASE
        WHEN light_conditions = 'Daylight' THEN 'Daylight'
        ELSE 'Darkness'
    END AS Light_Condition,
    SUM(number_of_casualties) AS CY_Casualties,
    CAST(
        SUM(number_of_casualties) * 100.0 /
        SUM(SUM(number_of_casualties)) OVER ()
    AS DECIMAL(5,2)) AS CY_Casualties_Percentage
FROM road_accident
WHERE YEAR(accident_date) = 2022
GROUP BY
    CASE
        WHEN light_conditions = 'Daylight' THEN 'Daylight'
        ELSE 'Darkness'
    END
ORDER BY CY_Casualties DESC

/* Casualties by Road Surface Conditions */
SELECT
    CASE
        WHEN road_surface_conditions = 'Dry' THEN 'Dry'
        WHEN road_surface_conditions = 'Wet or damp' THEN 'Wet'
        WHEN road_surface_conditions IN ('Snow', 'Frost or ice')
            THEN 'Snow / Ice'
        WHEN road_surface_conditions = 'Flood over 3cm. deep'
            THEN 'Flood'
        ELSE 'Other'
    END AS Road_Surface,
    SUM(number_of_casualties) AS CY_Casualties,
    COUNT(DISTINCT accident_index) AS CY_Accidents
FROM road_accident
WHERE YEAR(accident_date) = 2022
GROUP BY
    CASE
        WHEN road_surface_conditions = 'Dry' THEN 'Dry'
        WHEN road_surface_conditions = 'Wet or damp' THEN 'Wet'
        WHEN road_surface_conditions IN ('Snow', 'Frost or ice')
            THEN 'Snow / Ice'
        WHEN road_surface_conditions = 'Flood over 3cm. deep'
            THEN 'Flood'
        ELSE 'Other'
    END
ORDER BY CY_Casualties DESC

/* Casualties by Weather Conditions */
SELECT
    CASE
        WHEN weather_conditions IN (
            'Fine no high winds',
            'Fine + high winds'
        )
            THEN 'Fine'
        WHEN weather_conditions IN (
            'Raining no high winds',
            'Raining + high winds'
        )
            THEN 'Rain'
        WHEN weather_conditions IN (
            'Snowing no high winds',
            'Snowing + high winds'
        )
            THEN 'Snow'
        WHEN weather_conditions IN (
            'Fog or mist'
        )
            THEN 'Fog'
        ELSE 'Other'
    END AS Weather,
    SUM(number_of_casualties) AS CY_Casualties,
    COUNT(DISTINCT accident_index) AS CY_Accidents
FROM road_accident
WHERE YEAR(accident_date) = 2022
GROUP BY
    CASE
        WHEN weather_conditions IN (
            'Fine no high winds',
            'Fine + high winds'
        )
            THEN 'Fine'
        WHEN weather_conditions IN (
            'Raining no high winds',
            'Raining + high winds'
        )
            THEN 'Rain'
        WHEN weather_conditions IN (
            'Snowing no high winds',
            'Snowing + high winds'
        )
            THEN 'Snow'
        WHEN weather_conditions IN (
            'Fog or mist'
        )
            THEN 'Fog'
        ELSE 'Other'
    END
ORDER BY CY_Casualties DESC

/* Top 10 Locations by CY Casualties */
SELECT TOP 10
    local_authority AS Local_Authority,
    COUNT(accident_index) AS CY_Accidents,
    SUM(number_of_casualties) AS CY_Casualties
FROM road_accident
WHERE YEAR(accident_date) = 2022
GROUP BY local_authority
ORDER BY CY_Casualties DESC

/* Top 10 Police Forces by Casualties */
SELECT TOP 10
    police_force AS Police_Forces,
    SUM(number_of_casualties) AS CY_Casualties,
    COUNT(accident_index) AS CY_Accidents
FROM road_accident
WHERE YEAR(accident_date) = 2022
GROUP BY police_force
ORDER BY CY_Casualties DESC

/* Casualties by Speed Limit */
SELECT
    speed_limit AS Speed_Limit,
    SUM(number_of_casualties) AS CY_Casualties,
    COUNT(accident_index) AS CY_Accidents
FROM road_accident
WHERE YEAR(accident_date) = 2022
GROUP BY speed_limit
ORDER BY speed_limit

/* Top 10 Junction Details by Casualties */
SELECT TOP 10
    junction_detail AS Junction_Detail,
    junction_control AS Junction_Control,
    SUM(number_of_casualties) AS CY_Casualties,
    COUNT(accident_index) AS CY_Accidents
FROM road_accident
WHERE YEAR(accident_date) = 2022
GROUP BY
    junction_detail,
    junction_control
ORDER BY CY_Casualties DESC

/* Locations with Casualties more than 1500 */
SELECT
    local_authority AS Local_Authority,
    SUM(number_of_casualties) AS CY_Casualties,
    COUNT(accident_index) AS CY_Accidents
FROM road_accident
WHERE YEAR(accident_date) = 2022
GROUP BY local_authority
HAVING SUM(number_of_casualties) > 1500
ORDER BY CY_Casualties DESC