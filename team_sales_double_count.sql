-- Total sales by manager's team: finding and fixing a double count (Oracle)

-- Original query: runs without errors, but sales handled by two salespeople
-- on the same team are counted twice after the join.
SELECT sp.MANAGER, SUM(s.TOTAL_AMOUNT) AS TEAM_SALES
FROM PUR_SALES s
JOIN PUR_SALES_CONTACT sc ON s.SALES_ID = sc.SALES_ID
JOIN PUR_SALESPERSON sp ON sc.SALESPERSON_ID = sp.SALESPERSON_ID
GROUP BY sp.MANAGER;

-- Check 1: do the team totals add up to the company total?
SELECT SUM(TOTAL_AMOUNT) AS COMPANY_TOTAL FROM PUR_SALES;

SELECT SUM(TEAM_SALES) AS SUM_OF_TEAMS FROM (
    SELECT sp.MANAGER, SUM(s.TOTAL_AMOUNT) AS TEAM_SALES
    FROM PUR_SALES s
    JOIN PUR_SALES_CONTACT sc ON s.SALES_ID = sc.SALES_ID
    JOIN PUR_SALESPERSON sp ON sc.SALESPERSON_ID = sp.SALESPERSON_ID
    GROUP BY sp.MANAGER
);

-- Check 2: which sales have more than one salesperson?
SELECT sc.SALES_ID, sp.SALESPERSON_ID, sp.MANAGER, s.TOTAL_AMOUNT
FROM PUR_SALES_CONTACT sc
JOIN PUR_SALESPERSON sp ON sc.SALESPERSON_ID = sp.SALESPERSON_ID
JOIN PUR_SALES s ON sc.SALES_ID = s.SALES_ID
WHERE sc.SALES_ID IN (SELECT SALES_ID
                      FROM PUR_SALES_CONTACT
                      GROUP BY SALES_ID
                      HAVING COUNT(*) > 1)
ORDER BY sc.SALES_ID;

-- Fix: keep one row per manager and sale before adding
SELECT MANAGER, SUM(TOTAL_AMOUNT) AS TEAM_SALES
FROM (SELECT DISTINCT sp.MANAGER, s.SALES_ID, s.TOTAL_AMOUNT
      FROM PUR_SALES s
      JOIN PUR_SALES_CONTACT sc ON s.SALES_ID = sc.SALES_ID
      JOIN PUR_SALESPERSON sp ON sc.SALESPERSON_ID = sp.SALESPERSON_ID)
GROUP BY MANAGER;
