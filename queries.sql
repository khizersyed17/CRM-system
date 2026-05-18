select 
Opportunities.title,
Opportunities.amount,
Opportunities.stage,
Customers.full_name,
customers.company_name
from Opportunities
inner join Customers
on Opportunities.customer_id = Customers.customer_id;


select 
Opportunities.title,
Opportunities. amount,
Opportunities. stage,
Customers.full_name as customer_name,
Customers.company_name,
Contacts.phone as Contact_phone
from Opportunities
inner join Customers
on Opportunities.customer_id = Customers.customer_id
inner join Contacts
on Opportunities.contact_id = Contacts.contact_id;

select stage, 
       count(*) as total_deals,
       sum(amount) as total_amount
FROM opportunities
WHERE amount > 50000
group by stage
HAVING sum(amount) > 200000
ORDER by total_amount;

select 
      max(amount)
from Opportunities;
select 
      customers.full_name,
	  opportunities.title
from customers
left join opportunities
 on customers.customer_id = opportunities.customer_id;

-----------------Final Query-------------------
with pipeline_summary as (
select 
       c.full_name as customer_name,
	   c.company_name,
	   o.title as deal_title,
	   o.amount,
	   o.stage,
	   ct.phone as contact_phone
	   from customers c
	   left join opportunities o 
	     on c.customer_id = o.customer_id
	   left join contacts ct
	     on o.customer_id = ct.customer_id
), 

   stage_total as(
  select 
          stage, 
		  count(*) as total_deals,
		  sum(amount) as total_amount
  from opportunities
  group by stage
)
select 
      ps.customer_name,
	  ps.company_name,
	  ps.deal_title,
	  ps.amount,
	  ps.stage,
	  ps.contact_phone,
      st.total_deals,
	  st.total_amount
from pipeline_summary ps
left join stage_total st
   on ps.stage = st.stage
 order by ps.amount DESC;
