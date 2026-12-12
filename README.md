# Social Media Analytics with SQL (+ GenAI-assisted querying)

A SQL mini project analysing a social media platform's data: who is most active, which posts and hashtags get
the most engagement, who the influencers are, and which users have gone quiet.

## Dataset
A `Social_Media` database with 7 related tables and ~7,000 synthetic rows:

| Table | Key columns |
|---|---|
| users | user_id, username, join_date, country |
| posts | post_id, user_id, content, created_at |
| comments | comment_id, post_id, user_id, comment_text, created_at |
| likes | like_id, post_id, user_id, created_at |
| followers | follower_id, user_id, follower_user_id, follow_date |
| hashtags | hashtag_id, tag_name, category |
| post_hashtags | id, post_id, hashtag_id |

## Questions answered
1. Most active users (posts + comments)
2. Most liked posts and their creators
3. Top countries by average engagement
4. Trending hashtags (used in more than 20 posts)
5. Top influencers (users with the most followers)
6. Followers who never interacted
7. Hashtags with the highest engagement
8. Busiest posting hours and days
9. Inactive users
10. Top countries with the most influencers

Each query has a short plain-English summary of what it does and what the output shows.

## GenAI angle
Before writing queries, the database schema was shared with a GenAI assistant as context, so prompts like
*"find trending hashtags used in more than 20 posts"* produce SQL that only uses real tables and columns.
Every generated query was then checked and adjusted by hand.

## Concepts used
`INNER` and `LEFT JOIN`s, `GROUP BY` / `HAVING`, aggregate functions, `COUNT(DISTINCT …)`,
date functions (`DAYNAME`, `WEEKDAY`), `ORDER BY … LIMIT`.

## How to run
1. Load the `Social_Media` dataset in MySQL (Workbench / DBeaver).
2. Run `social_media_analytics.sql` query by query.

## Author
**T S S V Vikyath**
