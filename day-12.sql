-- SQL Advent Calendar - Day 12
-- Title: North Pole Network Most Active Users
-- Difficulty: hard
--
-- Question:
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--
-- The North Pole Network wants to see who's the most active in the holiday chat each day. Write a query to count how many messages each user sent, then find the most active user(s) each day. If multiple users tie for first place, return all of them.
--

-- Table Schema:
-- Table: npn_users
--   user_id: INT
--   user_name: VARCHAR
--
-- Table: npn_messages
--   message_id: INT
--   sender_id: INT
--   sent_at: TIMESTAMP
--

-- My Solution:

SELECT u.user_name, t.day, t.cnt
FROM (
    SELECT 
        sender_id,
        DATE(sent_at) AS day,
        COUNT(*) AS cnt,
        RANK() OVER (PARTITION BY DATE(sent_at) ORDER BY COUNT(*) DESC) AS rnk
    FROM npn_messages
    GROUP BY sender_id, DATE(sent_at)
) t
JOIN npn_users u
  ON t.sender_id = u.user_id
WHERE rnk = 1;
