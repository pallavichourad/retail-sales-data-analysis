# Retail Sales Data Analysis

A beginner-friendly portfolio project demonstrating retail transaction validation, Excel analysis, SQL querying, Python exploratory analysis, and a Power BI dashboard build plan.

> **Dataset note:** This is a synthetic practice dataset generated for learning. It does not represent a real company or real customer transactions.

## Dashboard preview

The dashboard preview below is displayed directly on this GitHub README. It is a static image; the Excel workbook contains the spreadsheet dashboard, and an interactive Power BI report can be added separately after creating the `.pbix` file in Power BI Desktop.

![Retail Sales Dashboard](screenshots/dashboard-preview.png)

## Business objective
Analyse retail transactions to understand revenue, order patterns, product/category performance, regional performance, and payment methods.

## Tools
- Microsoft Excel: data validation, formulas, summary analysis, charts
- SQL (PostgreSQL-compatible syntax): filtering, aggregation, grouping, sorting, and data-quality checks
- Python: Pandas-based exploratory analysis and Matplotlib charts
- Power BI: dashboard instructions and suggested DAX measures (the `.pbix` report must be created in Power BI Desktop)

## Repository structure
```text
retail-sales-data-analysis/
├── data/
│   └── retail_sales_dataset.csv
├── excel-analysis/
│   └── Retail_Sales_Analysis.xlsx
├── sql-queries/
│   └── retail_sales_analysis.sql
├── python-analysis/
│   └── analyze_sales.py
├── power-bi-dashboard/
│   └── README.md
├── screenshots/
│   └── dashboard-preview.png
└── README.md
```

## Dataset
The dataset contains 1,000 transaction rows and 10 columns:
`Order_ID`, `Order_Date`, `Customer_ID`, `Product`, `Category`, `Region`, `Quantity`, `Unit_Price`, `Sales`, and `Payment_Mode`.

## Validation performed
- Checked missing values.
- Checked duplicate order IDs.
- Verified `Sales = Quantity × Unit_Price`.
- Checked non-positive quantities and unit prices, and negative sales.

## Illustrative findings from this generated dataset
- Total revenue: ₹34,985,134
- Average order value: ₹34,985.13
- Highest-revenue category: Electronics
- Highest-revenue region: West
- Highest-revenue product: Laptop

These findings describe only this synthetic dataset and should not be interpreted as real-world business conclusions.

## How to use
1. Open `excel-analysis/Retail_Sales_Analysis.xlsx` in Excel and inspect the **Dashboard**, **Sales Data**, **Data Quality Report**, and analysis sheets.
2. Import `data/retail_sales_dataset.csv` into a SQL database table named `retail_sales`, then run queries in `sql-queries/retail_sales_analysis.sql`.
3. Install Python dependencies with `pip install pandas matplotlib`, then run:
   ```bash
   python python-analysis/analyze_sales.py
   ```
4. Follow `power-bi-dashboard/README.md` to create and save the Power BI `.pbix` file in Power BI Desktop.

## Limitations and next steps
- The dataset is synthetic and designed for practice.
- SQL examples use PostgreSQL syntax for monthly date grouping.
- The README dashboard preview is a static image. An interactive Power BI `.pbix` file is not included; create it in Power BI Desktop after importing the CSV.
- Add your own observations after reviewing the dashboard and query outputs. Be prepared to explain every formula, query, and chart in an interview.
