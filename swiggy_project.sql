create table swiggy
(
	State varchar(80),
	City varchar(80),
	Order_Date date,
	Restaurant_Name text,
	Location varchar(80),
	Category varchar(80),
	Dish_Name text,
	Price_INR numeric(10,2),
	Rating numeric(10,2),
	Rating_Count int
)

select * from swiggy

-------------------- backup file
create table backup_swiggy as select * from swiggy
select * from backup_swiggy

------------------- null value chek
select * from backup_swiggy
where
	state is null
	or city is null
	or order_date is null
	or restaurant_name is null
	or location is null
	or category is null
	or dish_name is null
	or price_INR is null
	or rating is null
	or rating_count is null
	
select * from backup_swiggy	

------------------- trim
select trim(category) from backup_swiggy

-------------------- update trim
update backup_swiggy
set category = trim(category)

------------------ standrized state
update backup_swiggy
set state = initcap(state),
	 City = initcap(City),
	 Restaurant_Name = trim(initcap(Restaurant_Name)),
	 location = trim(initcap(location)),
	 category = trim(initcap(category)),
	 dish_name = trim(initcap(dish_name))
where state is not null
or city is not null
or Restaurant_name is not null
or location is not null
or category is not null
or dish_name is not null

select * from backup_swiggy

-------------------------------------------- BRD
-- 1. Find the total number of records/orders in the Swiggy dataset. 
select count(*) from backup_swiggy

--2. Find the total number of unique states in the dataset. 
select count(distinct(State)) from backup_swiggy

--3. Find the total number of unique cities in the dataset.
select count(distinct(City)) from backup_swiggy 

--4. Find the number of unique restaurants in each city and display the cities in descending order of restaurant count. 
select city,count(distinct(restaurant_name)) as  un_no_res from backup_swiggy
group by city 
order by count(distinct(restaurant_name)) desc

--5. Find the top 10 restaurants having the highest number of records/orders. 
select restaurant_name, count(*) as total_ord from backup_swiggy
group by restaurant_name
order by count(*) desc limit 10

--6. Find the average price of all dishes. 
select * from backup_swiggy

select dish_name,round(avg(price_inr),2) from backup_swiggy
group by dish_name
--order by round(avg(price_inr),2) desc

--7. Find the most expensive dish along with its restaurant name and price. 
select dish_name,restaurant_name,max(price_inr) from backup_swiggy
group by restaurant_name ,dish_name
order by max(price_inr) desc limit 1

--8. Find the cheapest dish along with its restaurant name and price. 
select dish_name,restaurant_name,min(price_inr) from backup_swiggy
group by restaurant_name,dish_name
order by min(price_inr) asc limit 1

--9. Find the most popular food category based on the number of records. 
select category,sum(rating) as ratind_sum from backup_swiggy 
group by category
order by sum(rating) desc limit 1

--10. Find the average dish price for each food category. 
select Category,round(avg(price_inr),2) from backup_swiggy group by Category

--11. Find all restaurants having an average rating of 4 or above. 
select restaurant_name,round(avg(rating),2) as avg_rating from backup_swiggy
group by restaurant_name
having avg(rating) >= 4

--12. Find the top 10 highest-rated restaurants based on average rating. 
select restaurant_name,avg(rating) as avg_rating from backup_swiggy
group by restaurant_name
order by avg(rating) desc limit 10

--13. Find the average rating for each city.
select city,round(avg(rating),2) as avg_rating from backup_swiggy
group by city
order by avg(rating) desc

--14. Find the top 10 restaurants based on rating count. 
select restaurant_name,rating_count from backup_swiggy
order by rating_count desc limit 10

--15. Find the total number of dishes having a price greater than ₹500. 
select count(dish_name) from backup_swiggy
where price_inr >500

--16. Find the food categories whose average price is less than ₹200. 
select category , avg(price_inr) from backup_swiggy
group by category
having price_inr < 200
order by count(dish_name) asc

--17. Find the total number of cities and unique restaurants in each state. 
select state,count(distinct(city)) as unique_city,count(distinct(restaurant_name)) as unique_res from backup_swiggy
group by state

--18. Find the month-wise number of records/orders using Order Date. 
select extract(month from order_date), count(order_date) as no_of_orders from backup_swiggy
group by extract(month from order_date)

select * from backup_swiggy


--19. Find the top 10 dishes that are available in the highest number of different restaurants. 
select dish_name, count(restaurant_name) from backup_swiggy
group by dish_name
order by count(restaurant_name)  desc limit 10

--20. Find all dishes having a rating of 4 or above and a price below ₹300.
select dish_name,rating,price_inr from backup_swiggy
where rating >= 4 and price_inr < 300

--21. Find the food category having the highest average rating. 
select category, round(avg(rating)) as avg_rating from backup_swiggy
group by category
order by avg(rating) desc limit 1

--22. Find the top 10 cities having the highest average dish price. 
select city,round(avg(price_inr),2) as avg_price from backup_swiggy
group by city
order by avg(price_inr) desc limit 10

--23. Find the top 10 restaurants having an average rating of 4 or above and the highest rating count. 
select restaurant_name,avg(rating),max(rating_count) from backup_swiggy
group by restaurant_name
having avg(rating) >=4
order by max(rating_count) desc limit 10

--24. Find the state-wise average dish price. 
select state,round(avg(price_inr),2) from backup_swiggy
group by state

--25. Find the top 10 dishes based on average rating, considering only dishes that have at least 5 records.
select dish_name,round(avg(rating)),count(*) from backup_swiggy
group by dish_name
having count(*) >= 5
order by avg(rating) desc limit 10


select count(*) from backup_swiggy

----------------- delete duplicates
with duplicate as
(
	select * ,ctid,
	row_number() over(partition by state,city,order_date,restaurant_name,
					  location,category,dish_name,price_inr,rating,rating_count order by ctid) as rn
	from backup_swiggy
)
delete from backup_swiggy
where ctid in (select ctid from duplicate where rn >1)


--------- count
select count(*) from backup_swiggy
select * from backup_swiggy





















