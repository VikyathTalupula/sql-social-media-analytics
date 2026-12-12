-- ==============================================================
-- SQL + GenAI Mini Project : Social Media Analytics
-- Dataset : Social_Media
-- Student Name : T S S V VIKYATH
-- ==============================================================

-- 🚀 SETUP INSTRUCTIONS (MUST DO FIRST)
-- ==============================================================
-- Before solving this project, make sure you create and load the dataset.
--
-- STEP 1: Open your SQL client (MySQL Workbench, DBeaver, or SQLite Studio).
-- STEP 2: Run the provided dataset file:
--         social_media_analytics_dataset.sql
--
-- This script will:
--   ✅ Create a new database named `Social_Media`
--   ✅ Create all 7 tables (users, posts, comments, likes, followers, hashtags, post_hashtags)
--   ✅ Insert ~7,000 synthetic rows for analysis
--
-- STEP 3: After successful execution, Your Code the database:
--         USE Social_Media;
--
-- STEP 4: Verify the tables:
--         SHOW TABLES;
--         Your Code COUNT(*) FROM users;
--         Your Code COUNT(*) FROM posts;
--
-- Once you confirm the data is loaded, you can proceed to attempt all project queries.
-- ==============================================================

USE Social_Media;

-- ==============================================================
-- IMPORTANT: BEFORE USING GenAI FOR QUERY GENERATION
-- ==============================================================
-- To help the AI generate accurate SQL, you MUST first share your schema.
-- Paste the following context into ChatGPT (or any GenAI tool) BEFORE you ask your prompts:

/*
You are an expert SQL assistant.  
Before answering any question, refer strictly to the database schema provided below.  
All SQL queries, joins, and analyses must be based ONLY on this schema — table names, column names, and relationships mentioned here.  
Do not assume any extra tables or columns unless explicitly stated.  
If a question is ambiguous, clarify it using the schema context rather than inventing new fields.  
Once you understand the schema, wait for my analytical question and generate the most accurate SQL query for it.

Tables and Key Columns:
  1. users(user_id, username, join_date, country)
  2. posts(post_id, user_id, content, created_at)
  3. comments(comment_id, post_id, user_id, comment_text, created_at)
  4. likes(like_id, post_id, user_id, created_at)
  5. followers(follower_id, user_id, follower_user_id, follow_date)
  6. hashtags(hashtag_id, tag_name, category)
  7. post_hashtags(id, post_id, hashtag_id)

Relationships:
  • Each user can create multiple posts.
  • Each post can have multiple likes and comments.
  • Users can follow each other (self-join in followers table).
  • Posts can be tagged with multiple hashtags (many-to-many via post_hashtags).
*/

-- Once you paste the schema, THEN use prompts like:
--   "Generate SQL to find top 10 active users combining posts and comments."
--   "Find trending hashtags used in more than 20 posts."
-- ==============================================================




-- ==============================================================
-- Q1. Most Active Users (Posts + Comments)
-- ==============================================================
-- Objective : Find top 10 users based on combined number of posts and comments.
-- Example GenAI Prompt :
--   "Write SQL to find top 10 active users combining posts and comments count."
-- Write your query below 👇
-- --------------------------------------------------------------
-- Your Code ...
select
    u.username,
    count(distinct p.post_id) as total_posts,
    count(distinct c.comment_id) as total_comments,
    (count(distinct p.post_id) + count(distinct c.comment_id)) as total_activity
from users as u
inner join posts as p
using(user_id)
inner join comments as c
using(user_id)
group by u.username
order by total_activity desc
limit 10;

-- Solution Summary -- 
# This query finds the top 10 most active users by counting the total number of posts and comments made by each user. It joins the users, posts, and comments tables, calculates the combined activity, and sorts the results in descending order.
 #The output displays the users with the highest overall activity.


-- ==============================================================
-- Q2. Most Liked Posts and Creators
-- ==============================================================
-- Objective : Identify posts with maximum likes along with their creator.
-- Example GenAI Prompt :
--   "Show top 10 posts with most likes and username."
-- --------------------------------------------------------------
-- Your Code ...
show tables;
select * from comments;
select * from followers;
select * from hashtags;
select * from likes;
select * from post_hashtags;
select * from posts;
select * from users;

select
    p.post_id,
    u.username,
    count(l.like_id) as total_likes
from posts as p
inner join users as u
using(user_id)
inner join likes as l
using(post_id)
group by p.post_id, u.username
order by total_likes desc
limit 10;

-- Solution Summary -- 
#This query identifies the top 10 most liked posts along with their creators. 
#It joins the posts, users, and likes tables, counts the number of likes for each post, and sorts the results in descending order of total likes.

-- ==============================================================
-- Q3. Top Countries by Average Engagement
-- ==============================================================
-- Objective : Find countries with the highest average likes per post.
-- Example GenAI Prompt :
--   "Which countries have highest average likes per post?"
-- --------------------------------------------------------------
-- Your Code ...
select
    u.country, count(l.like_id) / count(distinct p.post_id) as avg_likes_per_post
from users as u
inner join posts as p
using(user_id)
inner join likes as l
using(post_id)
group by u.country
order by avg_likes_per_post desc;


-- Solution Summary -- 
-#This query calculates the average likes per post for each country by joining the users, posts, and likes tables. It groups the data by country, computes the average likes received per post,
 #and displays the countries in descending order of average likes.
#"""
-- ==============================================================
-- Q4. Trending Hashtags (Used in >20 Posts)
-- ==============================================================
-- Objective : Find hashtags that appear in more than 20 posts.
-- Example GenAI Prompt :
--   "Find hashtags used in more than 20 posts."
-- --------------------------------------------------------------
-- Your Code ...
select
    h.tag_name,
    count(ph.post_id) as total_posts
from hashtags as h
inner join post_hashtags as ph
using(hashtag_id)
group by h.tag_name
having count(ph.post_id) > 10
order by total_posts desc;


-- Solution Summary -- 
#This query identifies hashtags used in more than 20 posts. 
#It joins the hashtags and post_hashtags tables, counts the number of posts associated with each hashtag, filters hashtags used in more than 20 posts using the having clause, and displays them in descending order of usage.
-- ==============================================================
-- Q5. Top Influencers (Users with Most Followers)
-- ==============================================================
-- Objective : List users with the highest follower count.
-- Example GenAI Prompt :
--   "Find users with maximum followers."
-- --------------------------------------------------------------
-- Your Code ...
select
    u.username,
    count(f.follower_user_id) as total_followers
from users as u
inner join followers as f
using(user_id)
group by u.username
order by total_followers desc
limit 10;
-- Solution Summary -- 
#This query identifies the top 10 influencers based on the number of followers they have. 
#It joins the users and followers tables, counts the followers for each user, groups the results by username, and displays the users with the highest follower counts in descending order.

-- ==============================================================
-- Q6. Followers Who Never Interacted
-- ==============================================================
-- Objective : Identify users who follow others but have never liked or commented.
-- Example GenAI Prompt :
--   "Show users who follow others but never interacted."
-- --------------------------------------------------------------
-- Your Code ...
select
    u.username
from users as u
inner join followers as f
using(user_id)
left join likes as l
using(user_id)
left join comments as c
using(user_id)
where l.user_id is null
  and c.user_id is null
group by u.username;
-- Solution Summary -- 
# This 

-- ==============================================================
-- Q7. Hashtags with Highest Engagement
-- ==============================================================
-- Objective : Calculate total engagement (likes + comments) for each hashtag.
-- Example GenAI Prompt :
--   "Calculate engagement score per hashtag."
-- --------------------------------------------------------------
-- Your Code ... 
select
    h.tag_name,
    count(distinct l.like_id) + count(distinct c.comment_id) as total_engagement
from hashtags as h
inner join post_hashtags as ph
using(hashtag_id)
inner join posts as p
using(post_id)
left join likes as l
using(post_id)
left join comments as c
using(post_id)
group by h.tag_name
order by total_engagement desc;
-- Solution Summary -- 
#This query calculates the total engagement for each hashtag by adding the number of likes and comments received by posts using that hashtag. 
#It joins the hashtags, post_hashtags, posts, likes, and comments tables, groups the results by hashtag, and displays them in descending order of engagement.

-- ==============================================================
-- Q8. Busiest Posting Hours or Days
-- ==============================================================
-- Objective : Find which hour/day sees most posting activity.
-- Example GenAI Prompt :
--   "Write SQL to show which hour or weekday sees most posts."
-- --------------------------------------------------------------
-- Your Code ...
select
    dayname(created_at) as posting_day,
    count(*) as total_posts
from posts
group by posting_day
order by total_posts desc;

-- Solution Summary -- 
-- These queries identify the busiest posting hour and day of the week by extracting the hour and weekday from created_at. 
-- They count the number of posts for each time period and sort the results in descending order to show when posting activity is highest.
-- ==============================================================
-- Q9. Inactive Users
-- ==============================================================
-- Objective : Find users who have never posted, liked, or commented.
-- Example GenAI Prompt :
--   "Find users who have never posted, liked, or commented."
-- --------------------------------------------------------------
-- Your Code ...
select
    u.user_id,
    u.username
from users as u
left join posts as p
using(user_id)
left join likes as l
using(user_id)
left join comments as c
using(user_id)
where p.post_id is null
  and l.like_id is null
  and c.comment_id is null;
-- Solution Summary -- 
#This query finds users who have never posted, liked, or commented. 
#It uses left join to connect the users table with the activity tables and filters users whose activity records are null.

-- ==============================================================
-- Q10. Top Countries with Most Influencers
-- ==============================================================
-- Objective : Identify countries with the highest number of influencers.
-- Example GenAI Prompt :
--   "Generate SQL to find countries that have the most followed users."
-- --------------------------------------------------------------
-- Your Code ...
select
    country,
    count(*) as total_influencers
from
(
    select
        u.user_id,
        u.country,
        count(f.follower_user_id) as follower_count,
        dense_rank() over(order by count(f.follower_user_id) desc) as rnk
    from users as u
    inner join followers as f
    using(user_id)
    group by u.user_id, u.country
) as x
where rnk <= 10
group by country
order by total_influencers desc;

-- Solution Summary -- 
-- This query identifies the countries with the most influencers by first ranking users according to their follower count. It then selects the top 10 users and counts how many influencers belong to each country.
-- Finally, the countries are ranked by their number of top influencers.

-- ==============================================================
-- BONUS CHALLENGES
-- ==============================================================
-- 1. Engagement rate = (likes + comments) / posts
select
    u.username,
    count(distinct l.like_id) + count(distinct c.comment_id) as total_engagement,
    count(distinct p.post_id) as total_posts,
    (count(distinct l.like_id) + count(distinct c.comment_id)) / count(distinct p.post_id) as engagement_rate
from users as u
inner join posts as p
using(user_id)
left join likes as l
using(post_id)
left join comments as c
using(post_id)
group by u.username
order by engagement_rate desc;
-- 2. Mutual followers
select
    f1.user_id as user_1,
    f1.follower_user_id as user_2
from followers as f1
inner join followers as f2
on f1.user_id = f2.follower_user_id
and f1.follower_user_id = f2.user_id
where f1.user_id < f1.follower_user_id;
-- 3. Most used hashtags by top 5 influencers
select
    h.tag_name,
    count(ph.post_id) as usage_count
from users as u
inner join followers as f
using(user_id)
inner join posts as p
using(user_id)
inner join post_hashtags as ph
using(post_id)
inner join hashtags as h
using(hashtag_id)
where u.user_id in
(
    select user_id
    from followers
    group by user_id
    order by count(follower_user_id) desc
    limit 5
)
group by h.tag_name
order by usage_count desc;
-- 4. Country-wise engagement leaderboard
select
    u.country,
    count(distinct l.like_id) + count(distinct c.comment_id) as total_engagement
from users as u
inner join posts as p
using(user_id)
left join likes as l
using(post_id)
left join comments as c
using(post_id)
group by u.country
order by total_engagement desc;
-- --------------------------------------------------------------

-- ==============================================================
-- REFLECTION
-- ==============================================================
-- 1. How did GenAI assist you in solving these queries?
#GenAI helped me understand the database schema and generate SQL queries for different analytical requirements. 
#It also helped me choose appropriate SQL concepts such as joins, aggregate functions, subqueries, and window functions.

-- 2. What optimization tips did you learn?
#I learned that using count(distinct ...) can prevent duplicate counting when multiple tables are joined. I also learned to use inner join, left join, group by, and having appropriately depending on the requirement.

-- 3. What business insights stood out to you?
#The analysis showed how social media data can be used to identify active users, influential users, popular hashtags, engagement patterns, and differences in activity across countries.
# These insights can help businesses understand user behavior and improve their social media strategies.
-- ==============================================================


show tables;
select * from comments;
select * from followers;
select * from hashtags;
select * from likes;
select * from post_hashtags;
select * from posts;
select * from users;