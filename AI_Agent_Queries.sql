-- =====================================================
-- PROJECT: AI Agent Quality Analysis
-- Data: 1000 customer chats handled by an AI agent
-- Goal: Use SQL to measure how accurate the AI is,
--       where it fails, and how satisfied customers are
-- =====================================================

-- Tell MySQL to run every query in this project,
-- not in the old ops_project database.
-- This line always stays at the top of the file.
USE ai_agent_project;

-- During import, 22 blank ratings were filled with -1
-- because the import stops on empty values.
-- First turn off MySQL safe update mode, then change
-- -1 back to NULL so the average rating stays correct.
SET SQL_SAFE_UPDATES = 0;
UPDATE conversations SET customer_rating = NULL WHERE customer_rating = -1;

-- Check: how many chats are in the table?
-- Expected answer is 1000, meaning no chat was lost.
SELECT COUNT(*) AS total_chats FROM conversations;

-- List all column names of the table,
-- so the next queries use the correct spelling.
DESCRIBE conversations;

-- Q1. How accurate is the AI agent?
-- Count chats for each verdict and convert the count
-- into a percentage. ROUND keeps 1 decimal place, so the
-- report can say 62.0% instead of a long number.
-- SUM(COUNT(*)) OVER () gives the total 1000 by itself,
-- so the total is not written by hand.
SELECT true_ai_verdict,
       COUNT(*) AS total_chats,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS percentage
FROM conversations
GROUP BY true_ai_verdict
ORDER BY total_chats DESC;


-- Q2. What type of mistakes does the AI make?
-- Only the 380 chats that were not fully correct are counted,
-- because correct chats have no error to study.
-- Percentage is taken out of these 380 chats, not out of 1000,
-- so the biggest error type stands out clearly.
SELECT true_error_type,
       COUNT(*) AS total_chats,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS percentage
FROM conversations
WHERE true_ai_verdict <> 'Correct'
GROUP BY true_error_type
ORDER BY total_chats DESC;

-- Q3. Which issue type is the AI weakest at?
-- Counting only mistakes is misleading, because a topic
-- with more chats will always show more mistakes.
-- So accuracy percentage is calculated for each issue type:
-- correct chats divided by total chats of that issue.
-- SUM with CASE counts only the Correct chats.
SELECT issue_type,
       COUNT(*) AS total_chats,
       SUM(CASE WHEN true_ai_verdict = 'Correct' THEN 1 ELSE 0 END) AS correct_chats,
       ROUND(SUM(CASE WHEN true_ai_verdict = 'Correct' THEN 1 ELSE 0 END) * 100.0 / COUNT(*), 1) AS accuracy_percentage
FROM conversations
GROUP BY issue_type
ORDER BY accuracy_percentage ASC;


-- Q4. How does a wrong answer affect customer rating?
-- Average rating is calculated for each verdict.
-- AVG ignores NULL values by itself, so the 22 blank
-- ratings do not pull the average down.
-- rated_chats shows how many customers actually gave a rating.
SELECT true_ai_verdict,
       COUNT(*) AS total_chats,
       COUNT(customer_rating) AS rated_chats,
       ROUND(AVG(customer_rating), 2) AS average_rating
FROM conversations
GROUP BY true_ai_verdict
ORDER BY average_rating DESC;

-- Q5. How much money did the company lose due to AI mistakes?
-- extra_refund holds the extra amount paid back by mistake.
-- Only chats with extra_refund above 0 are counted,
-- because the rest of the chats lost no money.
-- SUM gives the total loss, AVG gives the loss per such chat,
-- and MAX shows the single biggest loss.
SELECT COUNT(*) AS chats_with_extra_refund,
       ROUND(SUM(extra_refund), 2) AS total_extra_refund,
       ROUND(AVG(extra_refund), 2) AS average_extra_refund,
       ROUND(MAX(extra_refund), 2) AS biggest_extra_refund
FROM conversations
WHERE extra_refund > 0;

-- Q6. When the AI is wrong, does it hand over to a human?
-- Only the 380 chats that were not fully correct are counted,
-- because correct chats do not need a human.
-- If most of these chats were not escalated, it means
-- customers were left alone with a wrong answer.
SELECT escalated_to_human,
       COUNT(*) AS total_chats,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (), 1) AS percentage
FROM conversations
WHERE true_ai_verdict <> 'Correct'
GROUP BY escalated_to_human
ORDER BY total_chats DESC;

-- Q7. Does a wrong answer push the customer to leave?
-- Chats are grouped by verdict and churn risk together,
-- so the risk level can be compared across Correct,
-- Partially Correct and Wrong answers.
-- Percentage is taken inside each verdict group using
-- PARTITION BY, so each verdict adds up to 100 percent.
SELECT true_ai_verdict,
       churn_risk_true,
       COUNT(*) AS total_chats,
       ROUND(COUNT(*) * 100.0 / SUM(COUNT(*)) OVER (PARTITION BY true_ai_verdict), 1) AS percentage
FROM conversations
GROUP BY true_ai_verdict, churn_risk_true
ORDER BY true_ai_verdict, total_chats DESC;

-- Q8. Which chats are the most dangerous for the company?
-- All the worst conditions are combined in one query:
-- fraud issue, wrong answer, 1 star rating,
-- no human handover, and high churn risk.
-- These customers should be called back first,
-- before they leave the company.
SELECT conversation_id,
       conversation_date,
       city,
       issue_type,
       true_error_type,
       customer_rating,
       churn_risk_true
FROM conversations
WHERE issue_type = 'Fraud / Unauthorized Transaction'
  AND true_ai_verdict = 'Wrong'
  AND customer_rating = 1
  AND escalated_to_human = 'No'
  AND churn_risk_true = 'High'
ORDER BY conversation_date;