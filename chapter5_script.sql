-- Find Athletes from Summer or Winter Games
-- Write a query to list all athlete names who participated in the Summer or Winter Olympics. Ensure no duplicates appear in the final table using a set theory clause.

(select athlete_id as id,
		name
from summer_games
left join athletes
on summer_games.athlete_id = athletes.id)
union
(select athlete_id as id,
		name
from winter_games
left join athletes
on winter_games.athlete_id = athletes.id);

-- 

-- (select name
-- from athletes
-- inner join summer_games
-- on athletes.id = summer_games.athlete_id)
-- union
-- (select name
-- from athletes
-- inner join winter_games
-- on athletes.id = winter_games.athlete_id);




-- Find Countries Participating in Both Games

-- Write a query to retrieve country_id and country_name for countries in the Summer Olympics.
-- 		Add a JOIN to include the country’s 2016 population and exclude the country_id from the SELECT statement.
-- 		Repeat the process for the Winter Olympics.
-- 		Use a set theory clause to combine the results.

(select sg.year,
	country,
	cs.pop_in_millions
from summer_games as sg
left join countries as c
on sg.country_id = c.id
left join country_stats as cs
on c.id = cs.country_id
where cs.year like '2016%')
union all
(select wg.year,
	country,
	cs.pop_in_millions
from winter_games as wg
left join countries as c
on wg.country_id = c.id
left join country_stats as cs
on c.id = cs.country_id
where cs.year like '2016%')
order by country;

-- 

(select country, pop_in_millions
from countries
inner join summer_games
on countries.id = summer_games.country_id
inner join country_stats
on countries.id = country_stats.country_id
where country_stats.year = '2016-01-01')
	intersect
(select country, pop_in_millions
from countries
inner join winter_games
on countries.id = winter_games.country_id
inner join country_stats
on countries.id = country_stats.country_id
-- casting using :: as DATE
where country_stats.year::date = '2016-01-01');



-- Identify Countries Exclusive to the Summer Olympics
-- 		Return the country_name and region for countries present in the countries table but not in the winter_games table.
-- 		(Hint: Use a set theory clause where the top query doesn’t involve a JOIN, but the bottom query does.)

(select c.country,
		c.region
from summer_games as sg
left join countries as c
on c.id = sg.country_id)
except
(select c.country,
		c.region
from winter_games as wg 
left join countries as c
on c.id = wg.country_id);

-- 

(select country, region
from countries)
except
(select country, region
from countries
inner join winter_games
on countries.id = winter_games.country_id);