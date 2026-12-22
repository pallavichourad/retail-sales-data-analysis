from pathlib import Path
import pandas as pd
import matplotlib.pyplot as plt

DATA_PATH = Path(__file__).resolve().parents[1] / "data" / "retail_sales_dataset.csv"
OUTPUT_DIR = Path(__file__).resolve().parent / "outputs"
OUTPUT_DIR.mkdir(exist_ok=True)

df = pd.read_csv(DATA_PATH, parse_dates=["Order_Date"])

# Basic data-quality checks
print("Rows and columns:", df.shape)
print("\nMissing values:\n", df.isna().sum())
print("\nDuplicate Order_IDs:", df["Order_ID"].duplicated().sum())
print("Sales formula mismatches:", (df["Sales"] != df["Quantity"] * df["Unit_Price"]).sum())

# Key metrics
print("\nTotal revenue:", df["Sales"].sum())
print("Average order value:", df["Sales"].mean())
print("\nSales by category:\n", df.groupby("Category")["Sales"].sum().sort_values(ascending=False))
print("\nSales by region:\n", df.groupby("Region")["Sales"].sum().sort_values(ascending=False))

# Monthly trend
monthly = df.assign(Month=df["Order_Date"].dt.to_period("M").astype(str)).groupby("Month")["Sales"].sum()
ax = monthly.plot(kind="line", marker="o", title="Monthly Retail Sales")
ax.set_xlabel("Month")
ax.set_ylabel("Sales (INR)")
plt.xticks(rotation=45)
plt.tight_layout()
plt.savefig(OUTPUT_DIR / "monthly_sales_trend.png", dpi=160)
plt.close()

# Category comparison
category = df.groupby("Category")["Sales"].sum().sort_values(ascending=False)
ax = category.plot(kind="bar", title="Sales by Product Category")
ax.set_xlabel("Category")
ax.set_ylabel("Sales (INR)")
plt.tight_layout()
plt.savefig(OUTPUT_DIR / "sales_by_category.png", dpi=160)
plt.close()
