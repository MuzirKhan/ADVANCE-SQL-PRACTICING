use petrochemicals_production;
select * from products;
select * from production_units;
select * from production_batches;
select * from raw_material_consumption;
select * from production_batches;

set @avg_yield = (select avg(yield_percentage) from production_batches);
update production_batches set yield_percentage = @avg_yield where yield_percentage is null;


select product_id,avg(yield_percentage) from production_batches group by product_id order by product_id;

update production_batches set yield_percentage = null where yield_percentage = 94.09;

update production_batches set product_id = 5 where batch_id > 49;

update production_batches set yield_percentage = (select avg(percentage_yield) ;

select product_id from production_batches where yield_percentage is null;

with average_yield_by_product 
as (select product_id,avg(yield_percentage) as average_yeild
from 
production_batches 
group by product_id 
order by product_id),

null_batches as (
select product_id from production_batches where yield_percentage is null)

update production_batches set yield_percentage = (select average_yeild from average_yield_by_product a join null_batches n on a.product_id = n.product_id);
DELIMITER //
create procedure calculate_total_production(IN Start_DATE DATE, IN End_DATE DATE)
BEGIN
	select sum(quantity_produced) as total_quantity from production_batches where production_date between Start_Date and End_Date;
END //;
DELIMITER ;

select * from production_batches order by production_date; 

call calculate_total_production('2025-08-15','2025-09-18');

