create database mobile_recharge;
use mobile_recharge;
select * from users limit 5;

#1. Find the total number of recharges done by each city.

select users.city, count(recharge_tran.transaction_id) as total_recharges
from recharge_tran join users
on recharge_tran.user_id = users.user_id
group by users.city
order by total_recharges desc;

#2. Find the total number of successful recharges for each operator.

select users.operator, count(recharge_tran.status) as success_recharge_each_operator
from recharge_tran join users
on recharge_tran.user_id = users.user_id
group by users.operator
order by success_recharge_each_operator desc;

#3. Calculate the total recharge amount spent by users in each city.

select users.city, sum(recharge_tran.amount) as total_recharge_amount
from recharge_tran join users
on recharge_tran.user_id = users.user_id
group by users.city
order by total_recharge_amount desc;

#4. List all recharge plans along with the number of times they were used.

select recharge_plan, count(*) as times_used
from recharge_tran
group by recharge_plan
order by times_used desc;

#5. Find the top 5 users who spent the highest total recharge amount.

select users.user_name, sum(recharge_tran.amount) as total_recharge_amount
from recharge_tran join users
on recharge_tran.user_id = users.user_id
group by users.user_name
order by total_recharge_amount desc limit 5;

#6. Find the total number of failed recharges.

select count(status) as failed_recharge
from recharge_tran
where status = 'Failed';

#7. Find the success rate (%) of recharges for each operator.

select users.operator , 
round(sum(case when recharge_tran.status = 'Success' then 1 else 0 end)*100.0/count(*)
,2) as success_rate_percentage
from recharge_tran join users
on recharge_tran.user_id = users.user_id
group by users.operator
order by success_rate_percentage desc;

#8. Identify the peak recharge hour across all cities.

SELECT users.city,
HOUR(recharge_tran.recharge_time) AS recharge_hour,
COUNT(*) AS total_recharges
FROM recharge_tran JOIN users
ON recharge_tran.user_id = users.user_id
GROUP BY users.city, recharge_hour
order by total_recharges desc;

#9. Calculate the average recharge amount per city.

select users.city , round(avg(recharge_tran.amount),2) as Avg_recharge_amount
FROM recharge_tran JOIN users
ON recharge_tran.user_id = users.user_id
group by users.city
order by Avg_recharge_amount desc;

#10. Find the total number of recharges per operator per city.

select users.city,users.operator,
count(recharge_tran.transaction_id) as total_recharges
from recharge_tran join users
on recharge_tran.user_id = users.user_id
group by users.city , users.operator
order by total_recharges;