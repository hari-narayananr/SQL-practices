#Beginner to intermediate: 

#26. Count all actors.
select count(*) from actor;

#27. Count all films.
select count(*) from film;

#28. Count all customers
select count(*) from customer;

#29. Find the average film length.
select round(avg(length),2) as average_length from film;

#30. Find the minimum and maximum rental rate.
select min(rental_rate) as mininmum, max(rental_rate) as maximum from film;

#31. Find the average replacement cost.
select round(avg(replacement_cost),2) as replacement_cost from film;

#32. Count films by rating
select rating,count(*) as film_count from film group by rating order by film_count desc;

#33. Count films by rental rate
select rental_rate,count(*) as film_count from film group by rental_rate order by rental_rate desc;

#34. Find average length by rating.
select rating, round(avg(length),2) as average_duration from film group by rating order by average_duration desc;

#35. Count customers by store.
select store_id,count(*) as customer_count from customer group by store_id order by store_id;

#36. Find the longest film length in each rating.
select rating, max(length) as max_duration from film group by rating order by max_duration desc;

#37. Find the number of films with each rental duration.
select rental_duration,count(*) as film_count from film group by rental_duration order by rental_duration desc;

#38. Show rental rates with more than 200 films.
select rental_rate,count(*) as film_count from film group by rental_rate having film_count >200 order by rental_rate desc;

#39. Find rating groups whose average length exceeds 115 minutes.
select rating, round(avg(length),2) as average_duration from film group by rating having average_duration > 115 order by average_duration desc;

#40. Count payments and total revenue.
select count(*), sum(amount) as total_revenue from payment;

#Beginner to intermediate completed.