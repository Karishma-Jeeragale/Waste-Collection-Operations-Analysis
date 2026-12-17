select count(*) as total_pickups
from wasteanalysispickups;

select Pickup_Status,
count(*) as pickup_count
from wasteanalysispickups
group by Pickup_Status
order by pickup_count desc;

select 
round(sum(case when Pickup_Status='Completed' then 1 else 0 end) * 100.0 / count(Pickup_ID), 2) as completion_rate
from wasteanalysispickups;

select a.Area, a.City,
count(p.Pickup_ID) as total_pickups,
sum(case when p.Pickup_Status='Cancelled' then 1 else 0 end) as cancelled_pickups,
round(sum(case when p.Pickup_Status='Cancelled' then 1 else 0 end) * 100.0 / count(*),2) as cancellation_rate
from wasteanalysispickups as p
join wasteanalysiscustomers as c on p.Customer_ID=c.Customer_ID
join wasteanalysisareas as a on c.Area_ID=a.Area_ID
group by a.Area, a.City
order by cancellation_rate desc;

select a.Area, a.City,
count(p.Pickup_ID) as total_pickups,
round(avg(p.Pickup_Time_Min),2) as avg_pickup_time
from wasteanalysisareas as a
join wasteanalysiscustomers as c on a.Area_ID=c.Area_ID
join wasteanalysispickups as p on c.Customer_ID=p.Customer_ID
group by a.Area,a.City
order by avg_pickup_time desc;

select c.Customer_Type,
count(p.Pickup_ID) as total_pickups,
round(sum(p.Revenue),2) as total_revenue,
round(avg(p.Revenue),2) as avg_revenue_per_pickup
from wasteanalysiscustomers as c
join wasteanalysispickups as p on c.Customer_ID=p.Customer_ID
group by c.Customer_Type
order by total_revenue desc;

select c.Customer_ID, c.Customer_Type,
count(p.Pickup_ID)  as total_pickups,
round(sum(p.Revenue),2) as total_revenue
from wasteanalysiscustomers as c
join wasteanalysispickups as p on c.Customer_ID=p.Customer_ID
group by c.Customer_ID, c.Customer_Type
order by total_revenue desc
limit 10;

select c.Customer_Type,
count(p.Pickup_ID) as total_pickups,
round(count(p.Pickup_ID) * 100.0 / (select count(*) from wasteanalysispickups),2) as pickup_share_percentage
from wasteanalysiscustomers as c
join wasteanalysispickups as p on c.Customer_ID=p.Customer_ID
group by c.Customer_Type
order by total_pickups desc;

select d.Driver_ID,
count(p.Pickup_ID) as total_pickups
from wasteanalysisdrivers as d
join wasteanalysispickups as p on d.Driver_ID=p.Driver_ID
group by d.Driver_ID
order by total_pickups desc;

select d.Driver_ID,
count(p.Pickup_ID) as total_pickups,
sum(case when p.Pickup_Status='Completed' then 1 else 0 end) as completion_pickups,
round(sum(case when p.Pickup_Status='Completed' then 1 else 0 end) * 100 / count(*),2) as completion_rate 
from wasteanalysisdrivers as d
join wasteanalysispickups as p on d.Driver_ID=p.Driver_ID
group by d.Driver_ID
order by completion_rate desc;

select d.Experience_Years,
count(distinct d.Driver_ID) as number_of_drivers,
count(p.Pickup_ID) as total_pickups,
sum(case when p.Pickup_Status ='Completed' then 1 else 0 end) as completion_pickups,
round(sum(case when p.Pickup_Status='Completed' then 1 else 0 end) * 100 / count(p.Pickup_ID),2) as completion_rate
from wasteanalysisdrivers as d
join wasteanalysispickups as p on d.Driver_ID=p.Driver_ID
group by d.Experience_Years
order by d.Experience_Years desc;

select v.Vehicle_Type,
count(p.Pickup_ID) as number_of_pickups,
sum(case when p.Pickup_Status='Completed' then 1 else 0 end) as completed_pickups,
round(sum(case when p.Pickup_Status='Completed' then 1 else 0 end)* 100.0 / count(p.Pickup_ID),2) as completed_pickups
from wasteanalysisvehicles as v 
join wasteanalysispickups as p on v.Vehicle_ID=p.Vehicle_ID
group by v.Vehicle_Type
order by number_of_pickups desc;

select v.Vehicle_ID, v.Vehicle_Type, v.Fuel_Type,
count(p.Pickup_ID) as numer_of_pickups,
sum(p.Fuel_Cost) as total_fuel_cost
from wasteanalysisvehicles as v
join wasteanalysispickups as p on v.Vehicle_ID=p.Vehicle_ID
group by v.Vehicle_ID, v.Vehicle_Type, v.Fuel_Type
order by total_fuel_cost desc;

select v.Vehicle_ID, v.Vehicle_Type, v.Capacity_KG,
count(p.Pickup_ID) as number_of_pickups,
round(avg(p.Weight_KG), 2) as avg_weight_per_pickup,
round(avg(p.Weight_KG) * 100 / v.Capacity_KG, 2) as avg_utilization_percentage
from wasteanalysisvehicles as v
join wasteanalysispickups as p on v.Vehicle_ID=p.Vehicle_ID
group by v.Vehicle_ID, v.Vehicle_Type, v.Capacity_KG
order by avg_utilization_percentage desc;

select w.WasteType, 
count(p.Pickup_ID) as number_of_pickups,
sum(p.Weight_KG) as total_weight_kg,
round(sum(p.Revenue), 2) as total_revenue
from wasteanalysiswastetypes as w
join wasteanalysispickups as p on w.Wastetype_ID=p.Wastetype_ID
group by w.WasteType
order by total_revenue desc; 

select w.WasteType,
count(p.Pickup_ID) as number_of_pickups,
sum(p.Weight_KG) as total_weight_kg
from wasteanalysiswastetypes as w
join wasteanalysispickups as p on w.Wastetype_ID=p.Wastetype_ID
group by w.Wastetype
order by total_weight_kg desc;

select w.WasteType, w.CO2_Saved_per_KG,
count(p.Pickup_ID) as number_of_pickups,
sum(p.Weight_KG) as total_wieght_kg,
round(sum(p.Weight_KG) * w.CO2_Saved_per_KG, 2) as total_co2_saved
from wasteanalysiswastetypes as w
join wasteanalysispickups as p on w.Wastetype_ID=p.Wastetype_ID
group by w.WasteType, w.CO2_Saved_per_KG
order by  total_co2_saved desc; 

with area_cancellation as (
select a.Area, a.City,
count(p.Pickup_ID) as number_of_pickups,
sum(case when Pickup_Status='Cancelled' then 1 else 0 end) as cancellation_pickups,
round(sum(case when Pickup_Status ='Cancelled' then 1 else 0 end) * 100.0 / count(Pickup_ID), 2) as cancellation_rate
from wasteanalysispickups as p
join wasteanalysiscustomers as c on p.Customer_ID=c.Customer_ID
join wasteanalysisareas as a on c.Area_ID=a.Area_ID
group by a.Area, a.City
)
select * from area_cancellation
where cancellation_rate > (
select
round(sum(case when Pickup_Status='Cancelled' then 1 else 0 end) * 100.0 / count(Pickup_ID), 2) as cancellation_rate
from wasteanalysispickups )
order by cancellation_rate desc;



