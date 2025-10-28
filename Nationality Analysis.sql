use uciprojectportfolio;

-- Combining all datasets into one

CREATE VIEW AllRaces AS
SELECT 'U23 Men' AS Category, NationCode, `Rank`, FinalTime FROM U23Men
UNION ALL
SELECT 'U23 Women' AS Category, NationCode, `Rank`, FinalTime FROM U23Women
UNION ALL
SELECT 'Junior Men' AS Category, NationCode, `Rank`, FinalTime FROM JuniorMen
UNION ALL
SELECT 'Junior Women' AS Category, NationCode, `Rank`, FinalTime FROM JuniorWomen
UNION ALL
SELECT 'Elite Men' AS Category, NationCode, `Rank`, FinalTime FROM EliteMen
UNION ALL
SELECT 'Elite Women' AS Category, NationCode, `Rank`, FinalTime FROM EliteWomen;

-- Finding winners by nations
select category, NationCode, count(*) as wins
from AllRaces where `Rank`= 1
group by category, NationCode
order by Wins Desc;

-- Finding top overall country winners
select NationCode, count(*) as wins
from AllRaces where `Rank`= 1
group by category, NationCode
order by Wins Desc;

-- Find top 3 winners 
SELECT Category, NationCode, COUNT(*) AS PodiumFinishes
FROM AllRaces WHERE `Rank` <= 3
GROUP BY Category, NationCode
ORDER BY PodiumFinishes;

-- Nation with most top performers
SELECT NationCode, COUNT(*) AS Podiums
FROM AllRaces WHERE `Rank` <= 3
GROUP BY NationCode
ORDER BY Podiums DESC;


