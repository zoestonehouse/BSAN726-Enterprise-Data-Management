-- Data-quality audit on the PURCHASE database (Oracle)

-- 1. See exactly how each region is stored. Brackets show hidden spaces,
--    and LENGTH shows values that look the same but aren't.
SELECT REGION,
       '[' || REGION || ']' AS REGION_WITH_BRACKETS,
       LENGTH(REGION)       AS REGION_LENGTH,
       COUNT(*)             AS NUM_CUSTOMERS
FROM PUR_CUSTOMER
GROUP BY REGION
ORDER BY REGION;

-- Option A: fix the query and leave the data alone
SELECT COUNT(*) FROM PUR_CUSTOMER
WHERE UPPER(TRIM(REGION)) = 'MIDWEST';

-- Option B: standardize the data so every future query works
UPDATE PUR_CUSTOMER
SET REGION = 'MIDWEST'
WHERE UPPER(TRIM(REGION)) = 'MIDWEST';
COMMIT;

-- 2. Products listed below what they cost the company
SELECT PRODUCT_ID, PRODUCT_NAME, STANDARD_COST, LIST_PRICE
FROM PUR_PRODUCT
WHERE LIST_PRICE < STANDARD_COST;

-- 3. Sales whose total is not a whole number of units
SELECT SALES_ID, UNIT_PRICE, TOTAL_AMOUNT,
       ROUND(TOTAL_AMOUNT / UNIT_PRICE, 2) AS IMPLIED_QUANTITY
FROM PUR_SALES
WHERE MOD(TOTAL_AMOUNT, UNIT_PRICE) <> 0;
