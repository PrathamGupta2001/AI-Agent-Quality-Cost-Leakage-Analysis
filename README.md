# 📊 AI Agent Quality & Cost Leakage Analysis

🚀 Python, SQL and Power BI project analysing 1,000 AI customer support chats from September to December to measure answer accuracy, identify which issue types the AI struggles with, and calculate how much money wrong answers cost in extra refunds.

![Dashboard](Dashboard.png)

---

## 🎯 Problem

Companies are deploying AI agents to handle customer support, but a wrong answer is not just a bad experience. On money-related queries it can release refunds that should never have been paid. This project measures how accurate the AI agent is, where it fails most, and what those failures cost, so the risky queries can be routed to human agents.

---

## 📌 Key Metrics

- 💬 Total chats analysed: 1,000
- ✅ Correct answers: 62.0%
- 🟡 Partially correct answers: 23.0%
- ❌ Wrong answers: 15.0%
- 💸 Extra refund due to wrong answers: ₹52,660

---

## 🗂️ Dataset

- 📄 1,000 AI support chats covering September to December
- 🏷️ Fields include Chat_Date, Month, Issue_Type, Answer_Quality, Refund_Amount and Extra_Refund
- 🧩 Six issue types: Fraud / Unauthorized Transaction, Refund Request, Payment Failure, Delivery Status, Account / Login Issue and Product Information
- 📁 Source files: `ai_agent_conversations_dataset.csv` and `clean_ai_agent_data.csv`

---

## 🛠️ Tools Used

- 🐍 Python (Pandas) for data cleaning and preparing the analysis-ready dataset
- 🗄️ SQL for validation checks and analysis queries
- 📊 Power BI for the dashboard, KPI cards and DAX measures
- 📈 DAX for Total Chats, Correct %, Wrong Answer % and Extra Refund measures

---

## 🔍 What I Did

- 🧹 Cleaned the raw chat data in Python and fixed data types and missing values
- ✔️ Validated the cleaned data and wrote analysis queries in SQL
- 📐 Calculated correct, partially correct and wrong answer percentages
- 🆚 Compared error rate across all six issue types
- 📅 Tracked the monthly trend from September to December
- 💰 Measured extra refund leakage caused by wrong answers
- 🖥️ Built an interactive Power BI dashboard with month and issue type slicers

---

## 📌 Key Findings

- 📈 Wrong answers rose from 3.5% in September to 28.9% in December, while December also had the highest chat volume at 301 chats
- 🚨 Fraud had the highest error rate at 40.0%, but caused ₹0 extra refund. The risk there is wrong advice, not money
- 💸 Refund Request caused ₹50,011 of the ₹52,660 total extra refund, which is 95% of the loss
- ✅ Product Information was the most reliable category at only 1.7% wrong answers
- ⚠️ The AI fails on money-related issues, not on simple information queries

---

## 💡 Recommendations

- 👤 Add human approval for refund chats above a set amount before money is released
- 🛡️ Route Fraud queries directly to human agents because of the 40% error rate
- 🔎 Investigate what changed in December, such as a model update, a new policy, or seasonal volume pressure
- 🤖 Keep Product Information and Delivery Status fully automated, since the AI handles them reliably

---

## 📁 Files in This Repository

- 📄 `ai_agent_conversations_dataset.csv` - raw dataset
- 🐍 `Python_data_cleaning.ipynb` - Python notebook used for data cleaning
- ✨ `clean_ai_agent_data.csv` - cleaned, analysis-ready data
- 🗄️ `AI_Agent_Queries.sql` - SQL queries used for analysis
- 📊 `AI_Agent_Quality_Dashboard.pbix` - Power BI dashboard file
- 🖼️ `Dashboard.png` - dashboard screenshot

---

## 🌟 Skills Demonstrated

Python • Pandas • SQL • Power BI • DAX measures • Data cleaning • KPI reporting • Trend analysis • Cost leakage analysis • Business recommendations

---

## ⚠️ Limitation

The data covers four months, September to December, which is the period available after the AI agent was deployed. With a full year of data, seasonality could also be checked, since December volume may be higher due to sales and holidays.

---

⭐ If you found this project useful, feel free to explore the notebook, queries and dashboard file.
