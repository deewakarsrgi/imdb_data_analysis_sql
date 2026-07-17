
use imdb;
select * from movies;
show tables;
select name,year from movies;
select * from movies limit 10;
select * from movies limit 10 offset 10;
select name,year from movies order by year desc limit 10;
select * from movies order by year limit 10;
select distinct genre from movies_genres;
select * from directors;
select distinct first_name , last_name from directors;
select * from movies where rankscore >9;
select * from movies where rankscore >9 order by rankscore desc limit 20;
#List all movies released in the year 1998.
select * from movies where year =1998;
#Find the top 10 highest-rated movies.
select * from movies order by rankscore desc limit 10;
# find the null value in rating .
select * from movies where rankscore is null;
# find the not null in rating .
select * from movies where rankscore is not null;
use imdb;

#List all movies released in the year 1998.
select * from movies
where year=1998;
# Count the total number of movies in the dataset.
select count(*) from movies;
#Find the top 10 highest-rated movies.
select * from movies 
order by rankscore desc limit 10;
# How many movies were released each year?
select year, count(year) from movies 
group by year ;
#  What is the average rank (rating) of movies for each genre?
select mg.genre, round(avg(m.rankscore),2) from movies as m
join 
movies_genres as mg
on m.id=mg.movie_id
group by mg.genre;
# Find directors who have directed more than 5 movies.
select  d.first_name ,count(d.id) as movie_count from movies as m
join movies_directors as md
on m.id=md.movie_id 
join directors as d
on md.director_id= d.id
group by d.id having  movie_count >5 order by movie_count desc; 
# List all actors who acted in the movie 'Dosti'.
select a.first_name,a.last_name , m.name from movies as m 
join roles as r 
on m.id=r.movie_id
join actors as a
on r.actor_id= a.id
where name="dosti";
# Find the names of directors and the movies they directed in the 'Sci-Fi' genre.
select m.name,d.first_name,d.last_name from movies as m 
join movies_genres as mg 
on m.id=mg.movie_id
join movies_directors as md
on mg.movie_id=md.movie_id
join directors as d
on md.director_id=d.id
where genre='Sci-Fi';
#List the top 5 actors who have appeared in the maximum number of movies.
select a.first_name,a.last_name ,count(r.movie_id) as total_movie from actors as a
join roles as r
on a.id = r.actor_id
group by a.id order by total_movie desc limit 5;
# Find movies that have the word 'Star' in their title.
select * from movies 
where name like'%star%';
# Find all actors who have never acted in a movie directed by 'peter spirer'.
select * from actors where id  not in (
select r.actor_id from roles as r 
join movies_directors as md 
on r.movie_id=md.movie_id
join directors as d 
on md.director_id=d.id
join actors as a
on r.actor_id=a.id
where d.first_name ='peter' and d.last_name ='spirer');
# Which movie has the largest cast (most actors)? 
use imdb;
SELECT m.name, COUNT(a.id) AS actor_count 
FROM roles AS r
JOIN movies AS m ON r.movie_id = m.id
JOIN actors AS a ON r.actor_id = a.id 
GROUP BY m.id, m.name 
ORDER BY actor_count DESC 
LIMIT 1;
# create a View 
create view movieegenre as 
select * from movies 
join movies_genres as mg
on movies.id=mg.movie_id;
select * from movieegenre;
# Identify any movies that do not have a single genre associated with them.
use imdb;
select m.name,mg.genre from movies as m
left join movies_genres as mg
on m.id=mg.movie_id where genre is null;
#Find movies that are listed under more than 3 different genres.
select m.id,m.name, count(mg.genre) as genre_count from movies as m
join movies_genres as mg 
on m.id=mg.movie_id group by m.id having genre_count>3;
# List all actors whose names start with a special character or number (to identify data entry errors).
select * from actors where first_name regexp '[^A-Za-z]';
#Use a Window Function to rank movies by their rating within each genre. (Show the top 3 movies for every genre).
with ranking as (
select m.name,m.rankscore,mg.genre, dense_rank() over(partition by genre order by rankscore) as rankk from movies as m 
left join movies_genres as mg 
on m.id=mg.movie_id where rankscore is not null and genre is not null)
select * from ranking
where rankk<=3;
# For each director, find the difference in years between their first movie and their last movie.
select d.first_name,d.last_name ,(max(m.year) -min(m.year)) as Diff from movies as m 
join movies_directors as md 
on md.movie_id=m.id
join directors as d
on md.director_id =d.id
group by d.id order by diff desc;
#Create a CTE to find the average rating of movies for each year, then calculate the overall average of those yearly results.
with avrage as (
select  year ,avg(rankscore) as avrages from movies 
group by year)
select avg(avrages) from avrage;
#Rating Buckets: Use a CASE statement to categorize movies into 
#three groups: 'Blockbuster' (Rank > 8), 'Average' (Rank 5-8), and 'Low' (Rank < 5).
select*,
case 
when rankscore >8 
then 'Blockbuster'
when rankscore>5 and rankscore <8 
then 'Average'
else 'Low' 
end as Catogary from movies;
#Find actors who have an average movie rating of 8.0 or higher 
use imdb;
select a.first_name ,a.last_name , avg (m.rankscore) as rating from roles as r
join movies as m
on m.id=r.movie_id 
join actors as a
on r.actor_id = a.id
group by a.id having rating >8;
# Find all movies released before 1930 that have a rankscore higher than 7.0.
select * from movies 
where year <1930 and rankscore >7;
# Identify movies that have a title longer than 50 characters.
select name,length(name) as titel_length from movies
where length(name)>50;
#Count how many movies were made in the 1990s vs. the 2000s.
select count(*) as total_movies from movies
where year  between 1990 and 2000;









