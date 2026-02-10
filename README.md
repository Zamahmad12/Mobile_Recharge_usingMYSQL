Mobile Recharge Data Analysis using SQL

Hi! This project is a simple but practical SQL data analysis project where I worked with mobile recharge data to find useful patterns and business insights.
The goal was to understand how users recharge, which plans are most popular, when recharges happen most, and how success/failure rates vary across cities and operators.

Project Overview

In this project, I analyzed a large recharge transaction dataset using SQL.
I created tables, imported CSV data, joined datasets, and wrote analytical queries to answer real business-style questions.

This project focuses on:

Recharge usage patterns

Popular plans

Success vs failed transactions

City-wise and operator-wise trends

Peak recharge hours

Dataset Used

Two tables were used:

1. users

Contains customer details:

user_id

user_name

city

operator

2. recharge_tran

Contains recharge transaction details:

transaction_id

user_id

recharge_plan

amount

status

recharge_time

Tools & Skills Used
PowerBI
MySQL

SQL Joins

GROUP BY & Aggregations

Subqueries

Time functions (HOUR, DATE functions)

Business query writing

Business Questions Solved

Some of the questions I solved using SQL:

Total recharges done by each city

Most used recharge plans

Success vs failed recharge counts

Top users by total recharge amount

Success rate per operator

Peak recharge hour overall

City-wise peak recharge hour

Most popular recharge plan in each city
