use UciProjectPortfolio;

-- Adding all categories into one table
create view allCategories as
  SELECT 'U23 Men' AS Category, 'Men' AS Gender, FinalTime, `Rank` FROM U23Men
  UNION ALL
  SELECT 'U23 Women', 'Women', FinalTime, `Rank` FROM U23Women
  UNION ALL
  SELECT 'Junior Men', 'Men', FinalTime, `Rank` FROM JuniorMen
  UNION ALL
  SELECT 'Junior Women', 'Women', FinalTime, `Rank` FROM JuniorWomen
  UNION ALL
  SELECT 'Elite Men', 'Men', FinalTime, `Rank` FROM EliteMen
  UNION ALL
  SELECT 'Elite Women', 'Women', FinalTime, `Rank` FROM EliteWomen;

-- Finding winners by category

SELECT 
  Category,
  Gender,
  FinalTime AS WinningTime
FROM allCategories
WHERE `Rank` = 1
order by WinningTime;

-- Comparing winning times by Gender
select
Category,
Gender,
time_to_sec(FinalTime) AS WinningTimeSeconds
from allCategories
where `Rank` = 1
order by WinningTimeSeconds;

-- Seeing differences in Gender
WITH WinningTimes AS (
  SELECT 
    Category,
    Gender,
    TIME_TO_SEC(FinalTime) AS WinningTimeSeconds
  FROM allCategories
where `Rank` = 1
-- order by WinningTimeSeconds
)
SELECT 
  LEFT(Category, LOCATE(' ', Category) - 1) AS Level,  -- extracts 'U23', 'Junior', 'Elite'
  MAX(CASE WHEN Gender = 'Men' THEN WinningTimeSeconds END) AS MenWinningTime,
  MAX(CASE WHEN Gender = 'Women' THEN WinningTimeSeconds END) AS WomenWinningTime,
  (MAX(CASE WHEN Gender = 'Men' THEN WinningTimeSeconds END) -
   MAX(CASE WHEN Gender = 'Women' THEN WinningTimeSeconds END)) AS DifferenceInSeconds
FROM WinningTimes
GROUP BY Level;

-- Seeing the average times
SELECT 
  Category,
  Gender,
  AVG(TIME_TO_SEC(FinalTime)) AS AvgTimeSeconds,
  MIN(TIME_TO_SEC(FinalTime)) AS Fastest,
  MAX(TIME_TO_SEC(FinalTime)) AS Slowest
FROM allCategories
GROUP BY Category, Gender
order by fastest;
