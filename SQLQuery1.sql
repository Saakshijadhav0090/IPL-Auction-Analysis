--create database Ipl_Auction2023
--select * from dbo.Cleaned_ipl_auction_data_2023

--alter table dbo.Cleaned_ipl_auction_data_2023
--add ID int identity(1,1) primary key;

select top 10 * from dbo.Cleaned_ipl_auction_data_2023;

-- 🔹 Q1: Get all batsmen
select * from dbo.Cleaned_ipl_auction_data_2023
where TYPE = 'BATSMAN'

--Q2: Get all sold players

select * from dbo.Cleaned_ipl_auction_data_2023
where COST_IN_CR>0;

-- 🔹 🔹 Q3: Top 5 most expensive players

select TOP 5 * from dbo.Cleaned_ipl_auction_data_2023
where COST_IN_CR>0
ORDER BY COST_IN_CR DESC;
SELECT TOP 5 * FROM DBO.Cleaned_ipl_auction_data_2023
ORDER BY COST_IN_CR DESC;

-- 🧪 LEVEL 2: Aggregation (Important)
--🔹 Q4: Total spending per team

select Team, sum(COST_IN_CR) AS Total_Spending_CR
from dbo.Cleaned_ipl_auction_data_2023
group by Team
order by Total_Spending_CR DESC;

--🔹 Q5: Count players per team
select Team, count(*) as Total_Players
from dbo.Cleaned_ipl_auction_data_2023
group by Team
order by Total_Players DESC;

-- 👉 Which team spent the highest total money

select top 3 Team, ROUND(sum(COST_IN_CR), 2) AS Total_Spending_IN_CR             --( WE USE ROUND(----,2) BCS WE WANT TOTAL SPENDING IN 35.7 LIKE THIS NUMBER NOT IN 35.69000000)
from dbo.Cleaned_ipl_auction_data_2023
group by Team
order by Total_Spending_IN_CR DESC;


;
--🔹 Q6: Average price per player type (only sold)

select TYPE, ROUND(avg(COST_IN_CR), 2) AS Avg_Price_In_Cr
from dbo.Cleaned_ipl_auction_data_2023
where COST_IN_CR > 0
GROUP BY TYPE
ORDER BY Avg_Price_In_Cr DESC;

--🧪 LEVEL 3: CASE + Logic (Very Important)
--🔹 Q7: Sold vs Unsold players

select 
     CASE
        WHEN COST_IN_CR > 0 then 'Sold'
        ELSE 'Unsold'
        END AS Status,
        COUNT(*) as Count
        from dbo.Cleaned_ipl_auction_data_2023
        Group by
        case 
        when COST_IN_CR > 0 THEN 'Sold'
        ELSE 'Unsold'
        end;

-- for percent of sold and unsold

SELECT 
    CASE 
        WHEN COST_IN_CR > 0 THEN 'Sold'
        ELSE 'Unsold'
    END AS Status,
    COUNT(*) AS Count,
    ROUND(COUNT(*) * 100 / SUM(COUNT(*)) OVER (), 2) AS Percentage
FROM dbo.Cleaned_ipl_auction_data_2023
GROUP BY 
    CASE 
        WHEN COST_IN_CR > 0 THEN 'Sold'
        ELSE 'Unsold'
    END;

--🔹 Q8: Categorize players by price.

select Player_s_List, COST_IN_CR,
    CASE
      WHEN COST_IN_CR >= 5 THEN 'High Value'
      WHEN COST_IN_CR >= 2 THEN 'Medium Value'
      ELSE 'Low Value'
    END AS Price_Category
from dbo.Cleaned_ipl_auction_data_2023;

-- FOR DESC VALUE AND WHOLE NUMBER

SELECT 
    Player_s_List,
    Team,
    ROUND(COST_IN_CR, 0) AS COST_IN_CR,
    CASE
        WHEN COST_IN_CR >= 5 THEN 'High Value'
        WHEN COST_IN_CR >= 2 THEN 'Medium Value'
        ELSE 'Low Value'
    END AS Price_Category
FROM dbo.Cleaned_ipl_auction_data_2023
WHERE COST_IN_CR > 0
ORDER BY COST_IN_CR DESC;