-- 1. Dataset Overview
select count(*) as total_records, count(distinct player) as unique_players, min(year) as first_year, 
MAX(CAST(year AS INTEGER)) as latest_year, sum(case when year is null then 1 else 0 end) as missing_years
from IPL

-- 2. Total spending by year
select sum(amount) as total_spending, year
from IPL 
group by year

-- 3. Mean spending by role
select round(avg(amount),2) as mean_salary, role
from IPL
group by Role
order by mean_salary desc

-- 4. Mean spending by team
select round(avg(amount),2) as mean_salary, team
from IPL
group by team
order by mean_salary desc

-- 5. Highest valued players
SELECT player, role, team, amount, year
FROM IPL
ORDER BY amount DESC
LIMIT 15;

-- 6. Highest valued player by year
select player, max(amount) as total_spending, year, team
from IPL 
group by year

-- 7. Yearly spending by overseas versus Indian players
select sum(amount) as total_spending, year, "Player Origin"
from IPL
group by year, "Player Origin"

-- 8. 2018 and 2022 anlysis to understand the extreme spending
select player, amount, year
from IPL 
where year = '2018'
group by year, player
order by Amount desc

select player, amount, year
from IPL 
where year = '2022'
group by year, player
order by Amount desc

-- 9. Players who appeared in multiple options
select player, count(*) as auction_appearances, min(amount) as lowest_price, max(amount) as highest_price,
round(avg(amount), 2) as average_price
from ipl
group by Player
having auction_appearances > 1
order by auction_appearances desc, average_price desc

-- 10. Highest spender by year
WITH ranked_teams AS (
    SELECT year, team, SUM(amount) AS total_spending, 
    RANK() OVER (PARTITION BY year ORDER BY SUM(amount) DESC) AS spending_rank
    FROM IPL
    GROUP BY year, team)
SELECT year, team, total_spending
FROM ranked_teams
WHERE spending_rank = 1
ORDER BY year;

-- 11. Players without a year listed
select *
from IPL 
where year = ""



