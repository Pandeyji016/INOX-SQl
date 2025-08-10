--Ayush Pandey (925)

--1
SELECT movie_id, title, rating
FROM Movie
WHERE status = 'Now Showing';
--2
SELECT reviewer_name, review_date, content
FROM Review
WHERE movie_id = 500;
--3
SELECT user_id, name
FROM User
WHERE email IS NULL OR email = '';
--4
SELECT fi.item_id, fi.name, fs.rate
FROM FoodItem fi
JOIN FoodItemSize fs ON fi.item_id = fs.item_id;

--Business Studies
--5
SELECT 
u.user_id, 
u.name, 
COUNT(b.booking_id) AS total_bookings
 FROM Booking b
 JOIN User u ON b.user_id = u.user_id
 GROUP BY u.user_id, u.name
 ORDER BY total_bookings DESC;
 
 --6
SELECT
m.title,
SUM(p.transaction_amount) AS total_revenue
FROM Payment p
JOIN Booking b ON p.booking_id = b.booking_id
JOIN Show s ON b.show_id = s.show_id
JOIN Movie m ON s.movie_id = m.movie_id
GROUP BY m.title; 

--7
SELECT u.user_id, u.name,
(COALESCE(SUM(b.total_cost), 0) + COALESCE(SUM(f.total_cost), 0)) AS total_spending,
CASE
WHEN (COALESCE(SUM(b.total_cost), 0) + COALESCE(SUM(f.total_cost), 0)) > 10000 THEN 'High'
WHEN (COALESCE(SUM(b.total_cost), 0) + COALESCE(SUM(f.total_cost), 0)) BETWEEN 5000 AND 10000
THEN 'Medium'
ELSE 'Low'
END AS spending_category
FROM User u
LEFT JOIN Booking b ON u.user_id = b.user_id
LEFT JOIN FoodOrder f ON u.user_id = f.booking_id
GROUP BY u.user_id, u.name
ORDER BY total_spending DESC;