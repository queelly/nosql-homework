CREATE KEYSPACE IF NOT EXISTS hw_test
WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};

USE hw_test;

CREATE TABLE IF NOT EXISTS post_user (
    user_id int,
    created_at timestamp,
    post_id int,
    username text static,
    content text,
    PRIMARY KEY (user_id, created_at, post_id)
) WITH CLUSTERING ORDER BY (created_at DESC);

SELECT post_id, content, created_at
FROM post_user
WHERE user_id = 1;

SELECT post_id, content, created_at, username
FROM post_user
WHERE user_id = 1
LIMIT 1;

SELECT post_id, content, created_at
FROM post_user
WHERE user_id = 1 AND created_at > '2025-02-26 00:00:00+0000';

CREATE TABLE IF NOT EXISTS post_topic_user_day (
    topic_id int,
    post_date date,
    posted_at timestamp,
    post_id int,
    user_id int,
    username text,
    PRIMARY KEY ((topic_id, post_date), posted_at, post_id)
) WITH CLUSTERING ORDER BY (posted_at DESC, post_id ASC);

SELECT user_id, username, post_id, posted_at
FROM post_topic_user_day
WHERE topic_id = 1 AND post_date = '2025-02-26';