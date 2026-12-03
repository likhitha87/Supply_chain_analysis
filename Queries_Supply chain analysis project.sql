use project_supply_chain_data;

select * from  Supplier_Performance;
select * from supply_chain_data;
desc supply_chain_data;

-- 1. Total Revenue
select sum(`Revenue generated`) as total_revenue from supply_chain_data;

-- 2. Total products sold
select sum(`Number of products sold`) as total_products_sold from supply_chain_data;

-- 3. Total stock available
select sum(`stock levels`) as total_stock_available from supply_chain_data;

-- 4. Average product price
select avg(Price) as average_price from supply_chain_data;

-- 5. Revenue by product type 
select `Product type`,sum(`Revenue generated`) AS Total_Revenue from supply_chain_data group by `Product type` order by Total_Revenue desc;

-- 6. Product sold by product type
select `Product type`,sum(`Number of products sold`) as total_products_sold from supply_chain_data group by `product type` order by total_products_sold desc;

-- 7. Average price by product type 
select `product type`,round(avg(price), 2) as average_price from supply_chain_data group by `Product type` order by average_price desc;  -- Rounds the average to 2 decimal places.

-- 8. Top 10 selling SKU's
select sku,sum(`Number of products sold`) as total_products_sold from supply_chain_data group by sku order by total_products_sold desc limit 10;

-- 9. Revenue by supplier
select `supplier name`,round(sum(`Revenue generated`), 2) as total_revenue from supply_chain_data group by `supplier name` order by total_revenue desc;

-- 10. Stock by supplier 
select `supplier name`,sum(`stock levels`) as total_stock from supply_chain_data group by `supplier name` order by total_stock desc;

-- 11. 	Average manufacturing cost by supplier
select `supplier name`,round(avg(`Manufacturing costs`), 2) as avg_manufacturing_cost from supply_chain_data group by `supplier name` order by avg_manufacturing_cost desc;

-- 12. Supplier wise production value
select `supplier name`,sum(`production volumes`) as total_production_value from supply_chain_data group by `supplier name` order by total_production_value desc;

-- 13. Avearge shipping cost by carrier
select `shipping carriers`,avg(`shipping costs`) as Average_shipping_cost from supply_chain_data group by `shipping carriers`;

-- 14. Average shipping time by carrier
select `shipping carriers`,avg(`shipping times`) as avg_shipping_times from supply_chain_data group by `shipping carriers` order by avg_shipping_times desc;

-- 15. Transportation mode uage
select `transportation modes`,count(*) as usage_count from supply_chain_data group by `transportation modes` order by usage_count desc;

-- 16. Revenue transportation mode
select `transportation modes`,round(sum(`Revenue generated`), 2) as total_revenue from supply_chain_data group by `transportation modes` order by total_revenue desc;

-- 17. Average lead time by product type
select `product type`,round(avg(`lead times`), 2) as avg_lead_time from supply_chain_data group by `product type` order by avg_lead_time asc;

-- 18. Average manufacturing 
select `product type`,round(avg(`manufacturing costs`), 2) as avg_manufacturing_cost from supply_chain_data group by `product type` order by avg_manufacturing_cost desc;

-- 19. Defect rate by product type
select `product type`,avg(`defect rates`) as avg_defect_rate from supply_chain_data group by `product type` order by avg_defect_rate desc;

-- 20. Insecption results summary
select `inspection results`,count(*) as result_count from supply_chain_data group by `inspection results` order by result_count desc;


select sum(`stock levels`) as total_stock from supply_chain_data;

select `stock levels` from supply_chain_data;
select count(`stock levels`) from supply_chain_data;
select sum(`stock levels`) from supply_chain_data;