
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