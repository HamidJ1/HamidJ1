-- Months with more than 500M sales in FY2026-27 (dummy data)
-- Database: PostgreSQL 18
select d.month_name, Round(sum(f.gross_amount),2) As total_sale
from fact_sales f
join dim_date d ON f.date_key = d.date_key
where FY_label = 'FY2026-27'
group by d.month_name, d.fiscal_Month_no
Having Sum(f.gross_amount) > 500000000
Order by d.fiscal_Month_no