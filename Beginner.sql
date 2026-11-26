#1. Show all columns for the first 10 actors.
select * FROM actor limit 10;

#2. Show only film titles.
select title from film;

#3. Show each film rating only once.
select distinct rating from film order by rating;

#4. Find actors whose first name is PENELOPE.
select * from actor where first_name = 'PENELOPE';

#5. Find films with rental_rate equal to 0.99.
select title from film where rental_rate = 0.99;

#6. Find films with a rental rate greater than 3.00.
select title,rental_rate from film where rental_rate >3;

#7. Find films that are rated PG-13.
select title, rating from film where rating = 'PG-13';

#8. Find films longer than 120 minutes.
select title,length from film where length > 120 order by length desc;

#9. Find customers who are active.
select customer_id, first_name, last_name, email from customer where active = 1 order by customer_id;

#10. Find customers who are inactive.
select customer_id, first_name, last_name, email from customer where active  != 1 order by customer_id;

#11. Find films whose title begins with A.
select title from film where title like 'A%';

#12. Find films whose title contains the word LOVE.
select title from film where title like '%LOVE%';

#13. Find actors whose last name is ALLEN or DAVIS.
select * from actor where last_name in ('ALLEN','DAVIS');

#14. Find films rated G or PG.
select title, rating from film where rating = 'G' or rating = 'PG' order by rating;

#15. Find films with rental rates between 1.00 and 3.00 inclusive.
select title, rental_rate from film where rental_rate between 1.00 and 3.00 order by rental_rate desc;

#16. Show the 10 most expensive-to-replace films.
select title, replacement_cost from film order by replacement_cost desc,title limit 10;

#17. Show the 15 shortest films.
select title,length from film order by length limit 15;

#18. Show the 10 most recently updated actors.
select * from actor order by last_update desc, actor_id desc limit 10;

#19. Find films with no original language specified.
select title from film where original_language_id is null;

#20. Find customers whose email is missing.
select customer_id, first_name, last_name from customer where email is null order by customer_id;

#21. Display actor names as one full_name column.
select concat(first_name,' ',last_name) as full_name from actor order by full_name;

#22. Show film titles in uppercase and lowercase
select title as original, upper(title) as upper, lower(title) as lower from film;

#23. Show each film title and its title length.
select title,char_length(title) as title_length from film order by title_length desc;

#24. Find films with rental duration of 7 days.
select title,rental_duration from film where rental_duration = 7;

#25. Return a page of films: rows 21–30 alphabetically.
select * from film order by title limit 10 offset 20;

# beginner completed
