create database joins;
use joins;

## Q1 ##
select distinct movie_id from movie_ratings;
###############################
## Q2 ##
select m.title, r.rating from movies m 
inner join movie_ratings r on m.id = r.movie_id;
###############################
## Q3 ##
select distinct m.title , m.budget from movies m
inner join movie_ratings r on m.id=r.movie_id;
###############################
## Q4 ##
select distinct m.* from movies m 
inner join movie_credits c on m.id = c.movie_id;
###############################
## Q5 ##
select distinct m.* from movies m
left join movie_ratings r on m.id= r.movie_id;
###############################
## Q6 ##
select m.* from movies m 
left join movie_ratings r on m.id = r.movie_id
where r.movie_id is null;
###############################
## Q7 ##
select m.title , AVG(r.rating) AS avg_rating from movies m 
left join movie_ratings r on m.id = r.movie_id
group by m.id,m.title order by avg_rating DESC;
###############################
## Q8 ##
select m.id , r.movie_id from movies m 
left join movie_ratings r on m.id=r.movie_id;
###############################
## Q9 ##
select m.id as movie_in_movies_only from movies m 
left join movie_ratings r on m.id = r.movie_id 
where r.movie_id is null
UNION 
select r.movie_id as movie_in_ratings_only from movie_ratings r 
left join movies m on r.movie_id = m.id
where m.id is null;
###############################
## Q10 ##
select id from movies union select movie_id from movie_ratings;
###############################
## Q11 ##
select id from movies union all select movie_id from movie_ratings;
###############################
## Q12 ##
select title from movies union all select cast(user_id as char) from movie_ratings;
###############################
## Q13 ##
SELECT m.id, m.title, COUNT(DISTINCT r.user_id) 
FROM movies m
INNER JOIN movie_ratings r
ON m.id = r.movie_id
GROUP BY m.id, m.title
HAVING COUNT(DISTINCT r.user_id) > 10;
###############################
## Q14 ##
SELECT m.id, m.title, AVG(r.rating)
FROM movies m
INNER JOIN movie_ratings r
ON m.id = r.movie_id
GROUP BY m.id, m.title
HAVING AVG(r.rating) >(
SELECT AVG(rating)
FROM movie_ratings
);
###############################
## Q15 ##
SELECT DISTINCT m.id, m.title
FROM movies m
INNER JOIN movie_credits c
ON m.id = c.movie_id
LEFT JOIN movie_ratings r
ON m.id = r.movie_id
WHERE r.movie_id IS NULL;

###############################
