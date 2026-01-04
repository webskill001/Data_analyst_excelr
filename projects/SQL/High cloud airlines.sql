-- -------- project high cloud airlines kpi's ----------
create database airlines;
use airlines;
select * from maindata;

select * from maindata 
limit 5;

select count(*) from maindata;
describe maindata;

ALTER TABLE maindata 
RENAME COLUMN `%Distance Group ID` TO `Distance_Group_ID`;

ALTER TABLE maindata 
RENAME COLUMN `# Available Seats` TO `Available_Seats`;

ALTER TABLE maindata 
RENAME COLUMN `From - To City` TO `From_To_City`;

ALTER TABLE maindata 
RENAME COLUMN `Carrier Name` TO `Carrier_Name`;

ALTER TABLE maindata 
RENAME COLUMN `# Transported Passengers` TO `Transported_Passengers`;

ALTER TABLE MAINDATA
RENAME COLUMN `%Airline ID` TO `Airline_ID`;

ALTER TABLE MAINDATA
RENAME COLUMN `%Datasource ID` TO `DatasourceID`;

ALTER TABLE MAINDATA
RENAME COLUMN `Month (#)` TO `Month`;

-- ----------------------------------------
CREATE VIEW ORDER_DATE AS
SELECT
    CONCAT(Year,'-', Month, '-', Day) AS order_date,
    Transported_Passengers,
    Available_Seats,
    From_To_City,
    Carrier_Name,
    Distance_Group_ID
FROM maindata;

select * from order_date;

-- --------------------------------

/*"1.calcuate the following fields from the Year	Month (#)	Day  fields ( First Create a Date Field from Year , Month , Day fields)"
   A.Year
   B.Monthno
   C.Monthfullname
   D.Quarter(Q1,Q2,Q3,Q4)
   E. YearMonth ( YYYY-MMM)
   F. Weekdayno
   G.Weekdayname
   H.FinancialMOnth
   I. Financial Quarter */
   
CREATE VIEW KPI1 AS
SELECT
YEAR(order_date) AS year_number,
MONTH(order_date) AS month_number,
DAY(order_date) AS day_number,
MONTHNAME(order_date) AS month_name,
CONCAT('Q', QUARTER(order_date)) AS quarter_number,
CONCAT(YEAR(order_date), '-', MONTHNAME(order_date)) AS year_month_number,
WEEKDAY(order_date) AS weekday_number,
DAYNAME(order_date) AS day_name,
CASE
WHEN QUARTER(order_date) = 1 THEN 'FQ4'
WHEN QUARTER(order_date) = 2 THEN 'FQ1'
WHEN QUARTER(order_date) = 3 THEN 'FQ2'
WHEN QUARTER(order_date) = 4 THEN 'FQ3'
END AS financial_quarter,
CASE
WHEN MONTH(order_date) = 1  THEN '10'
WHEN MONTH(order_date) = 2  THEN '11'
WHEN MONTH(order_date) = 3  THEN '12'
WHEN MONTH(order_date) = 4  THEN '1'
WHEN MONTH(order_date) = 5  THEN '2'
WHEN MONTH(order_date) = 6  THEN '3'
WHEN MONTH(order_date) = 7  THEN '4'
WHEN MONTH(order_date) = 8  THEN '5'
WHEN MONTH(order_date) = 9  THEN '6'
WHEN MONTH(order_date) = 10 THEN '7'
WHEN MONTH(order_date) = 11 THEN '8'
WHEN MONTH(order_date) = 12 THEN '9'
END AS financial_month,
CASE
WHEN WEEKDAY(order_date) IN (5,6) THEN 'Weekend'
WHEN WEEKDAY(order_date) IN (0,1,2,3,4) THEN 'Weekday'
END AS weekend_weekday,
Transported_Passengers,
Available_Seats,
From_To_City,
Carrier_Name,
Distance_Group_ID
FROM order_date;

select * from kpi1;
select count(*) from kpi1;





-- 2.  Load Factor percentage on a yearly , Quarterly , Monthly basis 

SELECT 
    YEAR(order_date) AS Year,
    QUARTER(order_date) AS Quarter,
    MONTH(order_date) AS Month,
    concat(round(SUM(Transported_Passengers)/1000000,2),'M') AS Total_Transported_pass,
    concat(round(SUM(Available_Seats)/1000000,2),'M') AS Total_Available_seats,
    round((SUM(Transported_Passengers) / NULLIF(SUM(Available_Seats), 0)) * 100,2)
        AS Load_Factor_Percentage
FROM order_date
GROUP BY 
    YEAR(order_date),
    QUARTER(order_date),
    MONTH(order_date)
ORDER BY 
    Year, Quarter, Month;
    
    
    
    
-- 3.  Load Factor percentage on a Carrier Name basis

SELECT 
    Carrier_Name,
    SUM(Transported_Passengers) AS Total_Transported_passengers,
    SUM(Available_Seats) AS Total_Available_seats,
    ROUND((SUM(Transported_Passengers) / SUM(Available_Seats)) * 100,
            2) AS Load_Factor_Percentage
FROM
    Maindata
GROUP BY Carrier_Name
order by Load_Factor_Percentage desc;



-- 4. Identify top 10 carrier names
 
SELECT 
    Carrier_name,
    concat(round(SUM(Transported_Passengers)/1000000,2),'M') AS Total_passangers
FROM
    kpi1
GROUP BY Carrier_Name
ORDER BY SUM(Transported_Passengers) DESC
LIMIT 10;





-- 5. display top routes  

select From_To_City ,
 count(DatasourceID) as Number_of_flights  from maindata
group by From_To_City 
order by count(From_To_City) desc
 limit 5;
 
 
 
-- 6. Weekday/ weekend load factor
select weekend_weekday,
	ROUND((SUM(Transported_Passengers) / SUM(Available_Seats)) * 100,
            2) AS Load_Factor_Percentage
from kpi1
group by weekend_weekday;


-- 7. Top 5 flights on distance group
select  Distance_Group_ID,
 count(DatasourceID) as Number_of_flights  from maindata
group by Distance_Group_ID 
order by count(DatasourceID) desc
 limit 5;





