# Write your MySQL query statement below
Select DATE_FORMAT(trans_date, '%Y-%m') as month , country , count(trans_date) as trans_count, SUM(Case when state = 'approved' Then 1 else 0  END) as approved_count,SUM(amount) as trans_total_amount, SUM(CASE
    WHEN state = 'approved' THEN amount
    ELSE 0 
    END) as approved_total_amount
from Transactions
GROUP BY DATE_FORMAT(trans_date, '%Y-%m'), country;