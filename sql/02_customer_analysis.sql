-- 1.不同性别的男女消费表现：消费人次、消费数、平均消费数
SELECT gender,
count(*) AS customer_count,
SUM(purchase_amount) AS total_amount,
AVG(purchase_amount) as avg_amount
FROM customer
GROUP BY gender

-- 2. 哪些订阅客户的消费金额高于整体平均水平？
SELECT
    customer_id,
    purchase_amount
FROM customer
WHERE subscription_status = 'Yes'
  AND purchase_amount > 
  (SELECT AVG(purchase_amount)
      FROM customer)
      
-- 3.平均评分最高的5种商品
SELECT item_purchased,COUNT(*) AS item_count,
ROUND(AVG(review_rating),2) as avg_rating
FROM customer
GROUP BY item_purchased
ORDER BY avg_rating DESC
LIMIT 5

-- 4.选择 Standard 和 Express 配送方式的客户，平均消费数是否存在差异？
SELECT shipping_type,
COUNT(*) AS customer_count,
ROUND(AVG(purchase_amount),2) AS avg_amount
FROM customer
WHERE shipping_type IN ("Standard","Express")
GROUP BY shipping_type

-- 5.订阅客户是否消费更多？
SELECT subscription_status,
ROUND(AVG(purchase_amount),2)
as avg_amount
FROM customer
GROUP BY subscription_status

-- 6.哪些商品最依赖折扣销售？
SELECT item_purchased,
ROUND(AVG(purchase_amount),2) AS avg_amount,
ROUND(100.0 * SUM(CASE WHEN discount_applied = 'Yes' THEN 1 ELSE 0 END) / COUNT(*),2) 
AS discount_rate
FROM customer
GROUP BY item_purchased
ORDER BY discount_rate DESC
LIMIT 10

-- 7.对客户进行新客、回头客和忠诚客户分层
WITH loyalty_measure AS (
SELECT customer_id,
CASE 
	WHEN previous_purchases = 1 THEN "NEW"
	WHEN previous_purchases >= 2 AND previous_purchases < 10 THEN 'Returning'
  ELSE "Loyal"
END AS loyalty
FROM customer
)
SELECT loyalty,
CONCAT(ROUND(100*COUNT(*)/(SELECT COUNT(*) FROM loyalty_measure),2),"%") AS loyalty_percentage
FROM customer c
JOIN loyalty_measure l
USING (customer_id)
GROUP BY loyalty

-- 8.每个商品类别中购买数量最多的前三种商品
WITH item_counts AS (
SELECT category,item_purchased,
COUNT(*) AS purchase_count
FROM customer
GROUP BY category,item_purchased
),
amount_rk AS (
SELECT *,
ROW_NUMBER() OVER(PARTITION BY category ORDER BY purchase_count DESC) AS rk
FROM item_counts
)
SELECT category,item_purchased,purchase_count
FROM amount_rk
WHERE rk<=3
ORDER BY category,purchase_count DESC

-- 9.previous_purchases >5的客户，订阅率是否高于其他客户？
WITH subscription_groups AS (
SELECT customer_id,subscription_status,
CASE 
	WHEN previous_purchases>5 THEN
		"High"
	ELSE
		"Low"
END AS customer_status
FROM customer
)
SELECT customer_status,
COUNT(*) AS total_customers,
SUM(
CASE WHEN subscription_status = 'Yes' 
THEN 1 ELSE 0 END) AS subscribed_customers,
CONCAT(ROUND(100.0 * SUM(
CASE WHEN subscription_status = 'Yes' THEN 1
ELSE 0 END) / COUNT(*),2),'%') 
AS subscription_rate
FROM subscription_groups 
GROUP BY customer_status

-- 10.不同年龄组的收入贡献
SELECT age_group,
COUNT(*) AS customer_count,
SUM(purchase_amount) AS total_revenue,
ROUND(AVG(purchase_amount), 2) AS avg_purchase_amount,
CONCAT(ROUND(100.0 * SUM(purchase_amount) /
(SELECT SUM(purchase_amount) FROM customer),2
),'%') AS revenue_percentage
FROM customer
GROUP BY age_group
ORDER BY total_revenue DESC