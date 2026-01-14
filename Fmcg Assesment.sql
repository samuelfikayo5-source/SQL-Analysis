SELECT * FROM dataabaseee.international_fmcg_sql_assessment;

-- checking for blanks and no blank was detected
select * from international_fmcg_sql_assessment
where SALES_ID = Null;

-- checking datatypes
describe international_fmcg_sql_assessment;

-- checking for duplicates and after checking no duplicates was found
Select SALES_ID, count(*) from international_fmcg_sql_assessment
GROUP BY SALES_ID
HAVING COUNT(*) > 1;

select * from international_fmcg_sql_assessment;

-- creating a column called Brand Subcategory where we can classify each brands
Alter Table international_fmcg_sql_assessment
Add Column Brand_Subcategory text;

-- creating another column Called Territories where we classify countries into francophone and anglophone
Alter Table international_fmcg_sql_assessment
Add Column Territories text;

-- creating a conditional statement for Brand to Brand Subcategory
select BRANDS,
case
When BRANDS = "castle lite" Then "Beer"
when BRANDS = "hero" Then "Beer"
when BRANDS = "trophy" Then "Beer"
when BRANDS = "budweiser" Then "Beer"
when BRANDS = "eagle lager" Then "Beer"
Else "Malt"
End As Brand_Subcategory
From international_fmcg_sql_assessment;

update international_fmcg_sql_assessment
SET Brand_Subcategory = case
When BRANDS = "castle lite" Then "Beer"
when BRANDS = "hero" Then "Beer"
when BRANDS = "trophy" Then "Beer"
when BRANDS = "budweiser" Then "Beer"
when BRANDS = "eagle lager" Then "Beer"
Else "Malt"
End;

-- creating a conditional statement for Country to terriotries
select COUNTRIES,
Case
when COUNTRIES = "Ghana" Then "Anglophone"
when COUNTRIES = "Nigeria" Then "Anglophone"
else "Francophone"
end as Territories
from international_fmcg_sql_assessment;

update international_fmcg_sql_assessment
set Territories = Case
when COUNTRIES = "Ghana" Then "Anglophone"
when COUNTRIES = "Nigeria" Then "Anglophone"
else "Francophone"
end;

select * from international_fmcg_sql_assessment;
# Answering the Questions

# (1) Within the space of the last three years, what was the profit worth of the breweries, inclusive of the anglophone and the francophone territories?
select sum(PROFIT) as profit_of_breweries_in_diff_territories, YEARS, Brand_Subcategory, Territories from international_fmcg_sql_assessment
where YEARS  >= 2017
group by Brand_Subcategory, Territories, YEARS;

# (2) Compare the total profit between these two territories in order for the territory manager, Mr. Stone made a strategic decision that will aid profit maximization in 2020
# Francophone made more profit than Anglophone territories
Select sum(PROFIT) as Total_Profit, Territories from international_fmcg_sql_assessment
group by Territories;

# (3) Country that generated the highest profit in 2019
select COUNTRIES, sum(PROFIT) as Total_Profit, YEARS from international_fmcg_sql_assessment
where YEARS = 2019
group by COUNTRIES, YEARS
order by Total_Profit desc
limit 1;

# (4) Help him find the year with the highest profit.
select sum(PROFIT) as Total_Profit, YEARS from international_fmcg_sql_assessment
group by YEARS
order by Total_Profit desc
limit 1;

# (5) Which month in the three years was the least profit generated?
select MONTHS as Months,YEARS, sum(PROFIT) as Total_Profit from international_fmcg_sql_assessment
where YEARS in (2017, 2018, 2019)
group by MONTHS, YEARS
order by Total_Profit
limit 1;

#(6) What was the minimum profit in the month of December 2018?
select MONTHS, YEARS, min(PROFIT) as min_Profit_dec_2018 from international_fmcg_sql_assessment
where YEARS = 2018 and MONTHS = "December"
group by MONTHS, PROFIT
order by min_Profit_dec_2018
Limit 1;

# (7) Compare the profit in percentage for each of the month in 2019
Select MONTHS, sum(PROFIT) as Monthly_Profit, (round(sum(PROFIT)*100.0) / (select sum(PROFIT) from international_fmcg_sql_assessment
where YEARS = 2019)) as Profit_Percentage From international_fmcg_sql_assessment
where YEARS = 2019
group by MONTHS;

# (8) Which particular brand generated the highest profit in Senegal?
select BRANDS, sum(PROFIT) as Total_Profit from international_fmcg_sql_assessment
where COUNTRIES = "Senegal"
Group by BRANDS, COUNTRIES
Order by Total_Profit Desc
limit 1;

#(9) Calculate profit over the month
select MONTHS, YEARS, sum(PROFIT) as Total_Profit from international_fmcg_sql_assessment
group by MONTHS, YEARS
order by MONTHS;

# (10) Within the last two years, the brand manager wants to know the top three brands consumed in the francophone countries
Select BRANDS, Territories from international_fmcg_sql_assessment
Where Territories = "Francophone" and YEARS >=2018
group by Territories, BRANDS
Order by BRANDS desc
limit 3;

# (11) Find out the top two choice of consumer brands in Ghana
select BRANDS,COST as Total_Sales, COUNTRIES from international_fmcg_sql_assessment
where COUNTRIES = "Ghana"
group by BRANDS,COST 
order by COUNTRIES desc 
limit 2;

# (12) Find out the details of beers consumed in the past three years in the most oil reached country in West Africa. 
select BRANDS as Beer, sum(QUANTITY) as Total_Quantity, sum(PROFIT) as Total_Profit from international_fmcg_sql_assessment
where COUNTRIES = "Nigeria" and YEARS >= 2017 and Brand_Subcategory = "Beer"
group by BRANDS;

# (13) Favorites malt brand in Anglophone region between 2018 and 2019.
Select BRANDS as Malt_Brand, REGION as Anglophone_Region from international_fmcg_sql_assessment
where YEARS = 2018 and 2019 and Territories = "Anglophone" and Brand_Subcategory = "Malt"
group by BRANDS, REGION;

# (14) Which brands sold the highest in 2019 in Nigeria?
select BRANDS, sum(COST) as Total_Sales from international_fmcg_sql_assessment
where COUNTRIES = "Nigeria" And YEARS = 2019
group by BRANDS
order by Total_Sales DESC
limit 1;

# (15) Favorites brand in South-South region in Nigeria
select BRANDS as Favorites_Brand, sum(COST) as Total_Sales, REGION from international_fmcg_sql_assessment
where REGION = "southsouth" and COUNTRIES = "Nigeria"
group by BRANDS
Order by Total_Sales desc
limit 1;

# (16) Beer consumption in Nigeria
select count(Brand_Subcategory) as Total_Beer, COUNTRIES from international_fmcg_sql_assessment
where Brand_Subcategory = "Beer" and COUNTRIES = "Nigeria"
group by Brand_Subcategory;

# (17) Level of consumption of Budweiser in the regions in Nigeria
select BRANDS, sum(COST) as level_of_consumption_of_Budweiser, REGION from international_fmcg_sql_assessment
where BRANDS = "Budweiser" and COUNTRIES = "Nigeria"
group by BRANDS, REGION
order by REGION;

#(18) Level of consumption of Budweiser in the regions in Nigeria in 2019 (Decision on Promo)
select BRANDS, sum(COST) as level_of_consumption_of_Budweiser, REGION from international_fmcg_sql_assessment
where BRANDS = "Budweiser" and COUNTRIES = "Nigeria" AND YEARS = 2019
group by BRANDS, REGION
order by REGION;

#(19) Country with the highest consumption of beer
select Brand_Subcategory as consumption_of_beer, COUNTRIES, sum(COST) as Total_Sales from international_fmcg_sql_assessment
where Brand_Subcategory = "Beer"
Group by Brand_Subcategory, COUNTRIES
order by Total_Sales desc
limit 1;

# (20) Highest sales personnel of Budweiser in Senegal
select SALES_REP as Sales_Personnel,sum(COST) as Total_Sales, count(BRANDS) as No_Of_Budweiser from international_fmcg_sql_assessment
where BRANDS = "Budweiser" and COUNTRIES = "senegal"
group by BRANDS, COUNTRIES, SALES_REP
order by No_of_Budweiser desc
limit 1;

# (21) Country with the highest profit of the fourth quarter in 2019
select sum(PROFIT) as Fourth_Q_Profit_2019, COUNTRIES from international_fmcg_sql_assessment
where YEARS = 2019 and MONTHS in ("October", "November", "December")
group by COUNTRIES
order by Fourth_Q_Profit_2019 desc
limit 1;