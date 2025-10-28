use uciprojectportfolio;

Select * from juniorWomen;

alter table juniorWomen
	rename column `Race Number` to RaceNumber,
    rename column `Nation Code` to NationCode,
    rename column `Final Time` to FinalTime,
    rename column `Time Behind` to TimeBehind;

alter table eliteMen
	rename column `Race Number` to RaceNumber,
    rename column `Nation Code` to NationCode,
    rename column `Final Time` to FinalTime,
    rename column `Time Behind` to TimeBehind;
    
alter table juniorMen rename column `Time Behind` to TimeBehind;

-- removing safe updates

Set SQL_SAFE_UPDATES = 0; 

Update u23Women
set Name = Replace(Name, '?', 'Ň')
where Name like '%?%';

alter table `u23 Women` rename to u23Women;

select * from eliteWomen;

-- removing plus on TimeBehind
Update eliteWomen
set TimeBehind = Replace(TimeBehind, '+', '');

-- changing datatypes
alter table u23Women
modify TimeBehind Time;

--  Correcting the time
Select TimeBehind,
	sec_to_time(Hour(TimeBehind) * 60 + Minute(TimeBehind)) as Corrected_Time
From eliteWomen;

select * from u23Women;

update u23Women
set TimeBehind = sec_to_time(
	Hour(TimeBehind) * 60 + Minute(TimeBehind)
);