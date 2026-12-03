-- 📊 Step 3: Core SQL Analysis (Must Do)

-- Now this is where your project becomes strong

-- 1. Total Players & Teams

select count(*) as Total_Players from dbo.Cleaned_ipl_auction_data_2023
select DISTINCT Team from dbo.Cleaned_ipl_auction_data_2023

-- 2. Total Spending by Each Team

select
    Team,
    ROUND(SUM(COST_IN_CR), 2) as Total_Spending_IN_CR
    from dbo.Cleaned_ipl_auction_data_2023
    group by Team
    order by Total_Spending_IN_CR DESC;
-- 👉 Insight: Which team spent the most?


-- 3. Top 10 Most Expensive Players

select * from dbo.Cleaned_ipl_auction_data_2023
select 
    Player_s_List,
    Team,
    COST_IN_CR
    from dbo.Cleaned_ipl_auction_data_2023
    order by COST_IN_CR DESC;

ALTER TABLE dbo.Cleaned_ipl_auction_data_2023
ALTER COLUMN COST_IN_CR DECIMAL(10,2);

--4 4. Role-wise Spending
-- 👉 Insight: Are teams investing more in bowlers or batsmen?

select
    TYPE,
    SUM(COST_IN_CR) AS Total_Spending_In_Cr
    from dbo.Cleaned_ipl_auction_data_2023
    group by TYPE
    order by Total_Spending_In_Cr DESC;

-- 5. Average Price by Type

select  
    TYPE,
    AVG(COST_IN_CR) AS AVG_PRICE
    from dbo.Cleaned_ipl_auction_data_2023
    group by TYPE;

-- 6. Indian vs Overseas Players

select * from dbo.Cleaned_ipl_auction_data_2023

select 
    Player_s_List,
    COUNT(*) as Total_Players,
    AVG(COST_IN_CR) AS Avg_Price
from dbo.Cleaned_ipl_auction_data_2023
group by Player_s_List;
    
SELECT 
    TYPE,
    COUNT(*) AS Total_Players,
    AVG(COST_IN_CR) AS Avg_Price
FROM Cleaned_ipl_auction_data_2023
GROUP BY TYPE;

--7. Price Category (You Already Started 👍)

SELECT 
    Players_List,
    Team,
    COST_IN_CR,
    CASE
        WHEN COST_IN_CR >= 5 THEN 'High Value'
        WHEN COST_IN_CR >= 2 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Price_Category
FROM Cleaned_ipl_auction_data_2023
ORDER BY COST_IN_CR DESC;



