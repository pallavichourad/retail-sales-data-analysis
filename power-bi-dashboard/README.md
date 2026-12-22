# Power BI Dashboard

A `.pbix` file is not generated automatically because it must be created and saved in Power BI Desktop. The supplied CSV is ready to import.

## Build the report
1. Open Power BI Desktop.
2. Select **Get data → Text/CSV**.
3. Import `../data/retail_sales_dataset.csv`.
4. In Power Query, confirm `Order_Date` is Date, `Quantity` is Whole Number, and `Unit_Price` and `Sales` are Decimal Number or Whole Number.
5. Select **Close & Apply**.

## Suggested measures (DAX)
```DAX
Total Revenue = SUM(retail_sales_dataset[Sales])

Total Orders = COUNTROWS(retail_sales_dataset)

Average Order Value = DIVIDE([Total Revenue], [Total Orders])

Total Customers = DISTINCTCOUNT(retail_sales_dataset[Customer_ID])

Total Units Sold = SUM(retail_sales_dataset[Quantity])
```

## Suggested visuals
- KPI cards: Total Revenue, Total Orders, Average Order Value, Total Customers.
- Line chart: Sales by Order_Date (month).
- Bar chart: Sales by Category.
- Bar chart: Sales by Region.
- Bar chart: Sales by Product.
- Slicers: Date, Category, Region, Payment_Mode.

Save the report as `Retail_Sales_Dashboard.pbix` in this folder and export a screenshot to `../screenshots/`.
