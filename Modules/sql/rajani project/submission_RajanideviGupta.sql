/*

-----------------------------------------------------------------------------------------------------------------------------------
                                               Guidelines
-----------------------------------------------------------------------------------------------------------------------------------

The provided document is a guide for the project. Follow the instructions and take the necessary steps to finish
the project in the SQL file			

-----------------------------------------------------------------------------------------------------------------------------------

                                                         Queries
                                               
-----------------------------------------------------------------------------------------------------------------------------------*/
use orders;
select * from address;
select * from carton;
select * from online_customer;
select * from order_header;
select * from order_items;
Select * from product;
Select * from product_class;
select * from shipper;

-- 1. WRITE A QUERY TO DISPLAY CUSTOMER FULL NAME WITH THEIR TITLE (MR/MS), BOTH FIRST NAME AND LAST NAME ARE IN UPPER CASE WITH 
-- CUSTOMER EMAIL ID, CUSTOMER CREATIONDATE AND DISPLAY CUSTOMER’S CATEGORY AFTER APPLYING BELOW CATEGORIZATION RULES:
	-- i.IF CUSTOMER CREATION DATE YEAR <2005 THEN CATEGORY A
    -- ii.IF CUSTOMER CREATION DATE YEAR >=2005 AND <2011 THEN CATEGORY B
    -- iii.IF CUSTOMER CREATION DATE YEAR>= 2011 THEN CATEGORY C
        -- HINT: USE CASE STATEMENT, NO PERMANENT CHANGE IN TABLE REQUIRED. [NOTE: TABLES TO BE USED -ONLINE_CUSTOMER TABLE]
    select  
    concat(
			case
				when customer_gender="F" then "MRS"
				when customer_gender="M" then "MR"
				Else "others"
				end,
				" ",
				upper(customer_fname),
				" ",
				upper(customer_lname)
		 ) as FullName,
         customer_email,
         customer_creation_date,
			case
				when year(customer_creation_date)<2005 then "CATEGORY A"
                when year(customer_creation_date)>=205 and year(customer_creation_date)<2011 then "CATEGORY B"
			    Else "CATEGORY C"
			end as customer_category
	from online_customer
    order by customer_category;
    

        





-- 2. WRITE A QUERY TO DISPLAY THE FOLLOWING INFORMATION FOR THE PRODUCTS, WHICH HAVE NOT BEEN SOLD:  PRODUCT_ID, PRODUCT_DESC, 
-- PRODUCT_QUANTITY_AVAIL, PRODUCT_PRICE,INVENTORY VALUES(PRODUCT_QUANTITY_AVAIL*PRODUCT_PRICE), NEW_PRICE AFTER APPLYING DISCOUNT 
-- AS PER BELOW CRITERIA. SORT THE OUTPUT WITH RESPECT TO DECREASING VALUE OF INVENTORY_VALUE.
	-- i.IF PRODUCT PRICE > 20,000 THEN APPLY 20% DISCOUNT
    -- ii.IF PRODUCT PRICE > 10,000 THEN APPLY 15% DISCOUNT
    -- iii.IF PRODUCT PRICE =< 10,000 THEN APPLY 10% DISCOUNT
    
    -- HINT: USE CASE STATEMENT, NO PERMANENT CHANGE IN TABLE REQUIRED. [NOTE: TABLES TO BE USED -PRODUCT, ORDER_ITEMS TABLE] 
    
  Select * from product;
  select * from order_items;
  select distinct product_id from order_items;
  select 
	p.product_id,
    p.product_desc,
    p.product_quantity_avail,
    p.product_price,
    (p.product_price*p.product_quantity_avail) as inventory_value,
    case
		when product_price>20000 then product_price*0.8
        when product_price>10000 then product_price*0.85
        else product_price*0.9
    end as NewPrice
  from product p 
		left join
	   order_items o
  on p.product_id=o.product_id
where p.product_id not in ( select product_id from order_items) 
order by inventory_value;


-- 3. WRITE A QUERY TO DISPLAY PRODUCT_CLASS_CODE, PRODUCT_CLASS_DESCRIPTION, COUNT OF PRODUCT TYPE IN EACH PRODUCT CLASS, 
-- INVENTORY VALUE (P.PRODUCT_QUANTITY_AVAIL*P.PRODUCT_PRICE). INFORMATION SHOULD BE DISPLAYED FOR ONLY THOSE PRODUCT_CLASS_CODE 
-- WHICH HAVE MORE THAN 1,00,000 INVENTORY VALUE. SORT THE OUTPUT WITH RESPECT TO DECREASING VALUE OF INVENTORY_VALUE.
	-- [NOTE: TABLES TO BE USED -PRODUCT, PRODUCT_CLASS]
    
select * from product;
select * from product_class;

select 
p.product_class_code,
pc.product_class_desc,
count(pc.product_class_desc) as count_of_product_type,
sum(p.product_quantity_avail*p.product_price)   as inventory_value
from
	product p
join
	product_class pc on p.product_class_code=pc.product_class_code
group by 
	pc.product_class_desc,pc.product_class_code
having 
	inventory_value>100000
order by
	inventory_value desc;

-- select * from
--     (select 
-- 		p.product_class_code,
-- 		pc.product_class_desc,
-- 		count(product_class_desc) over(partition by product_class_desc) as count_of_product_type,
-- 		p.product_quantity_avail*p.product_price as inventory_value
-- 	from product p
-- 			left join
-- 		 product_class pc
-- 	on p.product_class_code=pc.product_class_code) as temptbl
-- where inventory_value>100000
-- order by inventory_value desc;	



-- 4. WRITE A QUERY TO DISPLAY CUSTOMER_ID, FULL NAME, CUSTOMER_EMAIL, CUSTOMER_PHONE AND COUNTRY OF CUSTOMERS WHO HAVE CANCELLED 
-- ALL THE ORDERS PLACED BY THEM(USE SUB-QUERY)
	-- [NOTE: TABLES TO BE USED - ONLINE_CUSTOMER, ADDRESSS, ORDER_HEADER]

select * from online_customer;
select * from order_header;
select * from address;
select distinct order_status from order_header;

select 
		oc.customer_id,
        concat(upper(oc.customer_fname)," ",upper(oc.customer_lname)) as fullname,
		oc.customer_email,
        oc.customer_phone,
        a.country
from 
		online_customer oc 
join 
		order_header oh on oc.customer_id=oh.customer_id
join
		address a on oc.address_id=a.address_id
where
		oc.customer_id
In 
	(
		select 
			customer_id
		from 
			order_header
		group by
			customer_id
		having
			count(*)=sum(
						case 
							when order_status="cancelled" then 1  
                            else 0
						end 
						)
        
    );
    
   
 
-- 5. WRITE A QUERY TO DISPLAY SHIPPER NAME, CITY TO WHICH IT IS CATERING, NUMBER OF CUSTOMER CATERED BY THE SHIPPER IN THE CITY AND 
-- NUMBER OF CONSIGNMENTS DELIVERED TO THAT CITY FOR SHIPPER DHL(9 ROWS)
	-- [NOTE: TABLES TO BE USED -SHIPPER, ONLINE_CUSTOMER, ADDRESSS, ORDER_HEADER]
    
    Select * from shipper;
    select * from online_customer;
    select * from address;
    select * from order_header;
    
    select 
			s.shipper_name,
            a.city,
            count(distinct oc.customer_ID) as count_of_cust_served,
            count(oh.order_id) as consignment_count
	from 
		shipper s
	join
		order_header oh on s.shipper_id=oh.shipper_id
	join
		online_customer oc on oc.customer_id=oh.customer_id
	join 
		address a on a.address_id=oc.address_id
	where
		s.shipper_name="DHL"
	group by 
		a.city,s.shipper_name
    order by a.city;

    

-- 6. WRITE A QUERY TO DISPLAY CUSTOMER ID, CUSTOMER FULL NAME, TOTAL QUANTITY AND TOTAL VALUE (QUANTITY*PRICE) SHIPPED WHERE MODE 
-- OF PAYMENT IS CASH AND CUSTOMER LAST NAME STARTS WITH 'G'
	-- [NOTE: TABLES TO BE USED -ONLINE_CUSTOMER, ORDER_ITEMS, PRODUCT, ORDER_HEADER]
  
  select distinct payment_mode from order_header; 
  
  select 
		oc.customer_id,
        concat(upper(oc.customer_fname)," ",upper(oc.customer_lname)) as fullname,
        sum(oi.product_quantity) as total_quantity,
	    sum(oi.product_quantity*p.product_price) as total_value
 from 
		online_customer oc
 join  
		order_header oh on oc.customer_id=oh.customer_id
 join  
		order_items oi on oi.order_id=oh.order_id
 join 
	   product p on p.product_id=oi.product_id
 where 
	   oh.payment_mode="Cash" and oc.customer_lname like "G%"
 group by
	   oc.customer_id,fullname;
   

-- 7. WRITE A QUERY TO DISPLAY ORDER_ID AND VOLUME OF BIGGEST ORDER (IN TERMS OF VOLUME) THAT CAN FIT IN CARTON ID 10  
	-- [NOTE: TABLES TO BE USED -CARTON, ORDER_ITEMS, PRODUCT]
    
select * from carton;


-- First, get the volume of carton ID 10
SET @carton_volume = (
    SELECT c.len * c.width * c.height 
    FROM carton c 
    WHERE c.carton_id = 10
);

-- Then, use this variable in the main query
SELECT
    oi.order_id,
    SUM(p.len * p.width * p.height * oi.product_quantity) AS vol_of_order
FROM
    order_items oi
JOIN
    product p ON oi.product_id = p.product_id
GROUP BY
    oi.order_id
HAVING
    vol_of_order <= @carton_volume
ORDER BY
    vol_of_order DESC
LIMIT 1;


-- 8. WRITE A QUERY TO DISPLAY PRODUCT_ID, PRODUCT_DESC, PRODUCT_QUANTITY_AVAIL, QUANTITY SOLD, AND SHOW INVENTORY STATUS OF 
-- PRODUCTS AS BELOW AS PER BELOW CONDITION:
	
 	-- A.FOR ELECTRONICS AND COMPUTER CATEGORIES, 
		-- i.IF SALES TILL DATE IS ZERO THEN SHOW 'NO SALES IN PAST, GIVE DISCOUNT TO REDUCE INVENTORY',
        -- ii.IF INVENTORY QUANTITY IS LESS THAN 10% OF QUANTITY SOLD, SHOW 'LOW INVENTORY, NEED TO ADD INVENTORY', 
        -- iii.IF INVENTORY QUANTITY IS LESS THAN 50% OF QUANTITY SOLD, SHOW 'MEDIUM INVENTORY, NEED TO ADD SOME INVENTORY', 
        -- iv.IF INVENTORY QUANTITY IS MORE OR EQUAL TO 50% OF QUANTITY SOLD, SHOW 'SUFFICIENT INVENTORY'       
			-- [NOTE: TABLES TO BE USED -PRODUCT, PRODUCT_CLASS, ORDER_ITEMS] (USE SUB-QUERY)
-- B.FOR MOBILES AND WATCHES CATEGORIES, 
		-- i.IF SALES TILL DATE IS ZERO THEN SHOW 'NO SALES IN PAST, GIVE DISCOUNT TO REDUCE INVENTORY', 
        -- ii.IF INVENTORY QUANTITY IS LESS THAN 20% OF QUANTITY SOLD, SHOW 'LOW INVENTORY, NEED TO ADD INVENTORY',  
        -- iii.IF INVENTORY QUANTITY IS LESS THAN 60% OF QUANTITY SOLD, SHOW 'MEDIUM INVENTORY, NEED TO ADD SOME INVENTORY', 
        -- iv.IF INVENTORY QUANTITY IS MORE OR EQUAL TO 60% OF QUANTITY SOLD, SHOW 'SUFFICIENT INVENTORY'
-- C.REST OF THE CATEGORIES, 
		-- i.IF SALES TILL DATE IS ZERO THEN SHOW 'NO SALES IN PAST, GIVE DISCOUNT TO REDUCE INVENTORY', 
        -- ii.IF INVENTORY QUANTITY IS LESS THAN 30% OF QUANTITY SOLD, SHOW 'LOW INVENTORY, NEED TO ADD INVENTORY',  
        -- iii.IF INVENTORY QUANTITY IS LESS THAN 70% OF QUANTITY SOLD, SHOW 'MEDIUM INVENTORY, NEED TO ADD SOME INVENTORY', 
        -- iv. IF INVENTORY QUANTITY IS MORE OR EQUAL TO 70% OF QUANTITY SOLD, SHOW 'SUFFICIENT INVENTORY'
select
		p.product_id,
        p.product_desc,
        coalesce(sum(oi.product_quantity),0) as quantity_sold,
        case
			when pc.product_class_code IN ("Electronics","computer") then 
				case 
					when coalesce(sum(oi.product_quantity),0)=0 then "NO SALES IN PAST, GIVE DISCOUNT TO REDUCE INVENTORY"
                    when p.product_quantity_avail< 0.1*coalesce(sum(oi.product_quantity),1) then "LOW INVENTORY, NEED TO ADD INVENTORY"
                    when p.product_quantity_avail< 0.5*coalesce(sum(oi.product_quantity),1) then "MEDIUM INVENTORY, NEED TO ADD SOME INVENTORY"
                    when p.product_quantity_avail>= 0.5*coalesce(sum(oi.product_quantity),1) then "SUFFICIENT INVENTORY"
				end
			when pc.product_class_code IN ("Mobiles","Watches") then 
				case 
					when coalesce(sum(oi.product_quantity),0)=0 then "NO SALES IN PAST, GIVE DISCOUNT TO REDUCE INVENTORY"
                    when p.product_quantity_avail< 0.2*coalesce(sum(oi.product_quantity),1) then "LOW INVENTORY, NEED TO ADD INVENTORY"
                    when p.product_quantity_avail< 0.6*coalesce(sum(oi.product_quantity),1) then "MEDIUM INVENTORY, NEED TO ADD SOME INVENTORY"
                    when p.product_quantity_avail>= 0.6*coalesce(sum(oi.product_quantity),1) then "SUFFICIENT INVENTORY"
				end
			when pc.product_class_code NOT IN ("Mobiles","Watches","Electronics","computer") then 
				case 
					when coalesce(sum(oi.product_quantity),0)=0 then "NO SALES IN PAST, GIVE DISCOUNT TO REDUCE INVENTORY"
                    when p.product_quantity_avail< 0.3*coalesce(sum(oi.product_quantity),1) then "LOW INVENTORY, NEED TO ADD INVENTORY"
                    when p.product_quantity_avail< 0.7*coalesce(sum(oi.product_quantity),1) then "MEDIUM INVENTORY, NEED TO ADD SOME INVENTORY"
                    when p.product_quantity_avail>= 0.7*coalesce(sum(oi.product_quantity),1) then "SUFFICIENT INVENTORY"
				end
		end as "Inventory_Status"
from
		 product p
join
		 product_class pc on p.product_class_code=pc.product_class_code
join
		 order_items oi on oi.product_id=p.product_id
group by
		p.product_id,
        p.product_desc,
        oi.product_quantity
order by 
	   quantity_sold desc;
    
-- 9. WRITE A QUERY TO DISPLAY PRODUCT_ID, PRODUCT_DESC AND TOTAL QUANTITY OF PRODUCTS WHICH ARE SOLD TOGETHER WITH PRODUCT ID 201 
-- AND ARE NOT SHIPPED TO CITY BANGALORE AND NEW DELHI. DISPLAY THE OUTPUT IN DESCENDING ORDER WITH RESPECT TO TOT_QTY.(USE SUB-QUERY)
	-- [NOTE: TABLES TO BE USED -ORDER_ITEMS,PRODUCT,ORDER_HEADER, ONLINE_CUSTOMER, ADDRESS]
    
 
    select
			p.product_id,
            p.product_desc,
            
            coalesce(sum(oi.product_quantity),0) as total_quantity
	from 
		order_items oi
	join
		product p on p.product_id=oi.product_id
	join
		order_header oh on oh.order_id=oi.order_id
	join
        online_customer oc on oc.customer_id=oh.customer_id
	join
		address a on a.address_id=oc.address_id
	where 
		oi.order_id in (select order_id from order_items where product_id=201)
        and
		a.city not in ("bangalore","new delhi")
        and
        oi.product_id !=201
	group by
		p.product_id,
		p.product_desc,
        oi.product_quantity;

-- 10. WRITE A QUERY TO DISPLAY THE ORDER_ID,CUSTOMER_ID AND CUSTOMER FULLNAME AND TOTAL QUANTITY OF PRODUCTS SHIPPED FOR ORDER IDS 
-- WHICH ARE EVEN AND SHIPPED TO ADDRESS WHERE PINCODE IS NOT STARTING WITH "5" 
	-- [NOTE: TABLES TO BE USED - ONLINE_CUSTOMER,ORDER_HEADER, ORDER_ITEMS, ADDRESS]
    
    select 
		oh.order_id,
        oc.customer_id,
        concat(upper(oc.customer_fname),"  ",upper(oc.customer_lname)) as fullname,
        coalesce(sum(oi.product_quantity),0) as total_quantity
	from 
		order_items oi
	join
		order_header oh on oh.order_id=oi.order_id
	join
		online_customer oc on oc.customer_id=oh.customer_id
	join
		address a on a.address_id=oc.address_id
	where
	    oh.order_id%2=0 
        and
        a.pincode not in (select pincode from address where pincode like "5%")
    group by
		oh.order_id,
        oc.customer_id
	order by 
		oh.order_id;
        
      