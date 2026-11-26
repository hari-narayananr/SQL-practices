#Intermediate: joins and date functions 

#41. List each film and its language.
select film.title,language.name as language
from film 
join language
on film.language_id = language.language_id
LIMIT 20;
 
#42. List film titles with their category.
select film.title,category.name as category
from film 
join film_category on film.film_id = film_category.film_id
join category on film_category.category_id = category.category_id
LIMIT 20;

#43. List actors and films they appear in.
select film.title,actor.first_name,actor.last_name
from film 
join film_actor on film.film_id = film_actor.film_id
join actor on film_actor.actor_id = actor.actor_id
LIMIT 20;
 
#44. Count films in each category
select category.name as category,count(film.film_id) as film_count
from category 
join film_category on category.category_id = film_category.category_id
join film on film_category.film_id = film.film_id
group by film_category.category_id
order by film_count desc;

#45. List customers with their address.
select customer.first_name,customer.last_name,address.address
from customer 
join address on customer.address_id = address.address_id
limit 20;

#46. List addresses with city and country.
select address.address,city.city,country.country
from address
join city on address.city_id = city.city_id
join country on city.country_id = country.country_id
limit 20;

#47. List rentals with customer names.
select rental.rental_id,customer.first_name,customer.last_name,
rental.rental_date,rental.return_date
from rental
join customer on rental.customer_id = customer.customer_id;

#48. List payments with customer names and amounts.
select payment.payment_id,customer.first_name,customer.last_name,payment.amount
from customer
join  payment on customer.customer_id = payment.customer_id
limit 25;

#49. Show staff names and their store IDs.
select first_name,last_name,store_id
from staff
limit 20;

#50. Count rentals handled by each staff member.
select staff.staff_id,staff.first_name,staff.last_name,count(*) as rental_count
from staff
join rental on staff.staff_id = rental.staff_id
group by rental.staff_id
order by rental_count
limit 20;

#51. Show film inventory counts by store.
select store_id,count(*) as inventory_count
from inventory
group by store_id
order by inventory_count desc
limit 20;

#52. Find customers who have made payments above $100 in total.
select customer.customer_id,customer.first_name,customer.last_name,sum(payment.amount) as total
from customer
join  payment on customer.customer_id = payment.customer_id
group by payment.customer_id
having total>100
order by total;

#53. Find Top 10 customers by total payments.
select customer.customer_id,concat(customer.first_name,',',customer.last_name),
round(sum(payment.amount),2) as total
from customer
join  payment on customer.customer_id = payment.customer_id
group by payment.customer_id
order by total desc
limit 10;

#54. Show daily payment totals.
select date(payment_date) as day,round(sum(amount),2) as total
from payment
group by day
order by day,total;

#55. Show monthly payment totals.
select substring(payment_date,1,7) as month,round(sum(amount),2) as total
from payment
group by month
order by month,total;

#56. Find rentals that have not been returned.
SELECT rental_id, customer_id, inventory_id, rental_date 
FROM sakila.rental
where return_date is null;

#57. Calculate rental duration in days for returned rentals.
SELECT rental_id, customer_id, inventory_id, datediff(return_date,rental_date) as rental_duration
FROM sakila.rental
where return_date is not null
order by rental_duration desc;

#58. Find films and their actors for a particular title, e.g. ACADEMY DINOSAUR.
SELECT film.title,actor.first_name,actor.last_name
FROM film
join film_actor on film.film_id = film_actor.film_id
join actor on film_actor.actor_id = actor.actor_id
where title = 'ACADEMY DINOSAUR';

#59. Find customers who rented a film with the title ACE GOLDFINGER
select customer.customer_id,concat(customer.first_name,',',customer.last_name),film.title
from customer
join rental on customer.customer_id = rental.customer_id
join inventory on rental.inventory_id = inventory.inventory_id
join film on inventory.film_id = film.film_id
where film.title='ACE GOLDFINGER' ;

#60. Count rentals per film.
select film.film_id,film.title,count(*) as rental_count
from rental
join inventory on rental.inventory_id = inventory.inventory_id
join film on inventory.film_id = film.film_id
group by inventory.film_id
order by rental_count desc;

#Intermediate: joins and date functions completed.