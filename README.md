# Retail Analytics & Performance Dashboard

An end-to-end data analytics project leveraging **Microsoft Excel**, **MySQL Workbench**, and **Power BI** to transform raw retail sales data into actionable business intelligence, interactive KPIs, and inventory management insights.

---

## 📌 Project Overview

This project provides a comprehensive end-to-end retail performance analysis across sales transactions, customer demographics, and warehouse inventory levels. Raw datasets were structured and cleaned in Excel, ingested and queried in MySQL to build analytical logic and validate business metrics, and finally transformed into an interactive visual dashboard in Power BI.

---

## 🛠️ Tech Stack & Tools

- **Data Ingestion & Preprocessing:** Microsoft Excel (Data cleaning, validation, multi-tab data management)
- **Database Management & ETL:** MySQL Workbench (Relational schema design, data type harmonization, SQL queries using `JOIN`, `GROUP BY`, `CASE WHEN`)
- **Data Visualization & Analytics:** Power BI Desktop (DAX measures, relational data modeling, custom visuals, interactive slicers)
- **Documentation & Version Control:** Git & GitHub

---

## 📂 Repository Structure

```
Retail-Analytics-Dashboard/
│
├── data/
│   └── retail_analytics.xlsx         # Raw data (Sales_Transaction, Customer_Master, Inventory_Warehouse)
│
├── sql/
│   └── Retail_SQL.sql                # Data cleaning scripts, schema definition, and analytical queries
│
├── dashboard/
│   ├── Retail_Analytics_Dashboard.pbix # Interactive Power BI Dashboard file
│   └── Retail_Analytics_Dashboard.pdf  # Printable / Viewable PDF report export
│
├── images/
│   └── dashboard_preview.png         # Screenshots of completed Power BI dashboard
│
└── README.md                         # Project documentation
```

---

## 📊 Key Data Schema & Architecture

The data model connects three primary tables via 1-to-many (`1:*`) relationships:

1. **`Sales_Transaction`**
   - `Order_ID`, `Customer_ID`, `Product_ID`, `Store_ID`, `Order_Date`, `Ship_Date`, `Sales_Amount`, `Quantity`, `Discount`, `Shipping_Cost`, `Shipping_Delay_Days`, `Fulfillment_Status`
2. **`Customer_Master`**
   - `Customer_ID`, `Customer_Name`, `Loyalty_Tier`, `Region`, `Signup_Date`
3. **`Inventory_Warehouse`**
   - `Product_ID`, `Category`, `Stock_On_Hand`, `Reorder_Point`, `Unit_Cost`

---

## 🔍 Key SQL Transformations & Analytics

Key metrics and logic developed in MySQL include:

- **Sales Aggregations:** Total revenue, distinct order count, total units sold, and average order value.
- **Inventory Threshold Logic:**
  ```sql
  SELECT 
      product_id, 
      category, 
      stock_on_hand, 
      reorder_point,
      CASE 
          WHEN stock_on_hand <= reorder_point THEN 'Reorder Required'
          ELSE 'Sufficient Stock'
      END AS stock_status
  FROM inventory_warehouse;
  ```
- **Fulfillment & Logistics Efficiency:** Grouping fulfillment statuses (`On Time` vs `Delayed`) to calculate delay rates and shipping cost distributions.
- **Regional Customer Segmentation:** Joining sales data with customer master tables to evaluate regional performance across loyalty tiers (`Bronze`, `Silver`, `Gold`, `Platinum`).

---

## 📈 Power BI Visual Dashboard Features

- **Executive KPI Cards:** Top-level metrics for **Total Revenue (₹2.54K)**, **Total Orders (15)**, **Total Units Sold (20)**, and **Average Order Value (₹169.33)**.
- **Revenue by Category:** Bar chart analyzing revenue split between **Furniture** and **Electronics**.
- **Fulfillment Breakdown:** Donut chart illustrating fulfillment reliability percentage (*On Time* vs *Delayed*).
- **Regional Loyalty Breakdown:** Table matrix summarizing regional order counts and revenue by customer loyalty tier.
- **Interactive Slicers:** Dynamic filters for **Region**, **Date Range**, and **Stock Reorder Status** (*Reorder Required* vs *Sufficient Stock*).

---

## 💻 How to Replicate This Project

### Prerequisites
- Microsoft Excel
- MySQL Workbench 8.0+
- Power BI Desktop

### Steps
1. **Clone the Repository:**
   ```bash
   git clone https://github.com/YOUR-USERNAME/Retail-Analytics-Dashboard.git
   ```
2. **Setup the Database:**
   - Open MySQL Workbench.
   - Run `sql/Retail_SQL.sql` to initialize the database schema, import tables, and execute analytical queries.
3. **Load Power BI Report:**
   - Open `dashboard/Retail_Analytics_Dashboard.pbix` in Power BI Desktop.
   - Update data source pathways if necessary to point to `data/retail_analytics.xlsx`.

---

## 👨‍💻 Author

**K. Arvind**
- Data Analytics & SQL / Power BI Enthusiast
- Multi-disciplinary expertise in Excel Data Processing, Relational Database Querying, and Interactive Reporting.
