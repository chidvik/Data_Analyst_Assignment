
SELECT user_id, room_no
FROM (
    SELECT 
        user_id,
        room_no,
        booking_date,
        ROW_NUMBER() OVER (
            PARTITION BY user_id 
            ORDER BY booking_date DESC
        ) AS rn
    FROM bookings
) 
WHERE rn = 1;



SELECT 
    bc.booking_id,
    SUM(bc.item_quantity * i.item_rate) AS total_bill
FROM booking_commercials bc
JOIN items i 
    ON bc.item_id = i.item_id
JOIN bookings b 
    ON bc.booking_id = b.booking_id
WHERE strftime('%Y-%m', b.booking_date) = '2021-11'
GROUP BY bc.booking_id;



SELECT 
    bc.bill_id,
    SUM(bc.item_quantity * i.item_rate) AS bill_amount
FROM booking_commercials bc
JOIN items i 
    ON bc.item_id = i.item_id
WHERE strftime('%Y-%m', bc.bill_date) = '2021-10'
GROUP BY bc.bill_id
HAVING bill_amount > 1000;




WITH item_summary AS (
    SELECT 
        strftime('%Y-%m', bill_date) AS month,
        item_id,
        SUM(item_quantity) AS total_quantity
    FROM booking_commercials
    WHERE strftime('%Y', bill_date) = '2021'
    GROUP BY month, item_id
),
ranked AS (
    SELECT *,
        RANK() OVER (PARTITION BY month ORDER BY total_quantity DESC) AS highest_rank,
        RANK() OVER (PARTITION BY month ORDER BY total_quantity ASC) AS lowest_rank
    FROM item_summary
)
SELECT *
FROM ranked
WHERE highest_rank = 1 OR lowest_rank = 1;



WITH bill_summary AS (
    SELECT 
        bc.bill_id,
        b.user_id,
        strftime('%Y-%m', bc.bill_date) AS month,
        SUM(bc.item_quantity * i.item_rate) AS total_bill
    FROM booking_commercials bc
    JOIN items i 
        ON bc.item_id = i.item_id
    JOIN bookings b 
        ON bc.booking_id = b.booking_id
    WHERE strftime('%Y', bc.bill_date) = '2021'
    GROUP BY bc.bill_id, b.user_id, month
),
ranked AS (
    SELECT *,
        DENSE_RANK() OVER (
            PARTITION BY month 
            ORDER BY total_bill DESC
        ) AS rank_num
    FROM bill_summary
)
SELECT *
FROM ranked
WHERE rank_num = 2;