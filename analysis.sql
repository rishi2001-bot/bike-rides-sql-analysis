Select * from rides;
select * from stations;
select * from users;

-- GET COUNT OF ROWS PER TABLES
Select
(Select count(*) from rides) as total_rides,
(Select count(*) from stations) as total_station,
(Select count(*) from users) as total_user;

-- Summary Statistics
Select
	min(distance_km) as min_dist,
    max(distance_km) as max_dist,
    avg(distance_km) as avg_dist,
    min(TIMESTAMPDIFF(MINUTE, Start_time, end_time)) as  min_duration_mins,
	max(TIMESTAMPDIFF(MINUTE, Start_time, end_time)) as  max_duration_mins,
    avg(TIMESTAMPDIFF(MINUTE, Start_time, end_time)) as  avg_duration_mins
From rides;

-- Checking for false start for rides
SELECT
    SUM(
        CASE 
            WHEN TIMESTAMPDIFF(MINUTE, start_time, end_time) < 2 
            THEN 1 ELSE 0 
        END
    ) AS short_duration_trips,
	SUM(
        CASE 
            WHEN distance_km = 0 
            THEN 1 ELSE 0 
        END
    ) AS zero_distance_trips
FROM rides;

-- differnt membership
Select
	u.membership_level,
    count(r.ride_id) as total_rides,
    avg(r.distance_km) as avg_distance_km,
    avg(TIMESTAMPDIFF(MINUTE, r.Start_time, r.end_time)) as avg_duration_mins
from rides as r
join users as u
on r.user_id=u.user_id
group by u.membership_level
order by total_rides desc;

-- Peak Hours
select
	extract(Hour from start_time) as hour_of_day,
    count(*) as ride_count
from rides
group by hour_of_day
order by hour_of_day;

-- popular Station
select
	s.station_name,
    count(r.ride_id) as total_starts
from rides r
join stations s
on r.start_station_id=s.station_id
group by s.station_name
order by total_starts desc
limit 10;

-- Categorizing rides into Short, Medium, and Long
Select 
	Case
		when timestampdiff(Minute, start_time, end_time)<= 10 then "Short (<10m)"
        when timestampdiff(Minute, Start_time, end_time) between 11 and 30 then "Medium(11-30m)"
        else "Long(>30m)"
	END as ride_category,
    count(*) as count_of_rides
From rides
group by ride_category
order by count_of_rides desc;

-- Net flow for each station
WITH departures AS (
    SELECT start_station_id, COUNT(*) AS total_departures
    FROM rides
    GROUP BY start_station_id
),
arrivals AS (
    SELECT end_station_id, COUNT(*) AS total_arrivals
    FROM rides
    GROUP BY end_station_id
)
SELECT
    s.station_name,
    d.total_departures,
    a.total_arrivals,
    (a.total_arrivals - d.total_departures) AS net_flow
FROM stations s
JOIN departures d 
    ON s.station_id = d.start_station_id
JOIN arrivals a 
    ON s.station_id = a.end_station_id
ORDER BY net_flow ASC;

-- user retention
WITH monthly_signups AS (
    SELECT
        DATE_FORMAT(created_at, '%Y-%m-01') AS signup_month,
        COUNT(*) AS new_user_count
    FROM users
    GROUP BY signup_month
)
SELECT
    signup_month,
    new_user_count,
    LAG(new_user_count) OVER (ORDER BY signup_month) AS previous_month_count,
    (
        (new_user_count - LAG(new_user_count) OVER (ORDER BY signup_month))
        / NULLIF(LAG(new_user_count) OVER (ORDER BY signup_month), 0)
    ) * 100 AS mom_growth_percentage
FROM monthly_signups
ORDER BY signup_month;




