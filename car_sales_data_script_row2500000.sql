;with Cleaned_Car_Sales as (
   select distinct
      Salesperson,
      [Customer Name],
      [Car Make],
      [Car Model],
      [Car Year],
      TRY_CAST([Commission Rate] as decimal (10,2)) as Commission_Rate,
      TRY_CAST([Commission Earned] as decimal (10,2)) as Commission_Earned,
      TRY_CAST([Sale Price] as bigint ) as Sale_Price
  from [dbo].[car_sales_data]
  where TRY_CAST([Commission Rate] as decimal (10,2)) > 0 
    and TRY_CAST([Commission Earned] as decimal (10,2)) > 0 
    and TRY_CAST([Sale Price] as bigint ) > 0 
    )
    select
      Salesperson,
      [Customer Name],
      [Car Make],
      [Car Model],
      [Car Year],
      sum(Sale_Price) as Total_Gross_Sales,
      avg(Commission_Rate) as Avg_Commission_Rate,
      sum(Commission_Earned) as Total_Commission_Earned
  from Cleaned_Car_Sales
   group by Salesperson,[Customer Name],[Car Make],[Car Model],[Car Year]
    order by Total_Gross_Sales desc;

