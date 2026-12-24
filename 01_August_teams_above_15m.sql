-- Teams with more than 15M sales in August 2026 (dummy data)
-- Database: PostgreSQL 18
select t.team_name, t.manager_name, Round(Sum(f.gross_amount),2) AS total_Sale
from fact_sales f
Join dim_team T ON f.team_key = t.team_key
Where f.date_key Between 20260801 AND 20260831
Group by t.team_name, t.manager_name
Having Sum(f.gross_amount) > 15000000
Order by total_sale DESC;