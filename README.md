# 🛒 Zepto Inventory Analysis with SQL

> SQL data analysis of a quick-commerce product catalog: setting up the database in PostgreSQL, exploring and cleaning the data, and answering business questions about pricing, discounts, stock and revenue.

---

## 📌 Overview

**Business problem:** An online grocery business needs to know which products are priced well, which are out of stock, and where discounts and inventory are concentrated.

**What I did:**
- Created a PostgreSQL table and loaded a raw e-commerce inventory dataset
- Explored the data to understand its structure and quality
- Cleaned invalid records and fixed price units
- Wrote SQL queries to answer 8 business questions

---

## 📂 Dataset

| Item | Details |
|---|---|
| **Source** | Kaggle, Zepto product listings |
| **Size** | [3733 rows × 9 columns] |
| **Grain** | One row per product SKU (the same product can appear in several pack sizes or discounts) |

| Column | Description |
|---|---|
| `sku_id` | Unique ID for each product entry |
| `name` | Product name |
| `category` | Product category (Fruits, Snacks, Beverages, etc.) |
| `mrp` | Maximum retail price (converted from paise to ₹) |
| `discountPercent` | Discount on MRP |
| `discountedSellingPrice` | Price after discount (converted to ₹) |
| `availableQuantity` | Units in stock |
| `weightInGms` | Product weight in grams |
| `outOfStock` | Stock availability flag |
| `quantity` | Units per package |

---

## 🛠️ Tools

| Purpose | Tool |
|---|---|
| Database | PostgreSQL |
| SQL client | pgAdmin |
| Data format | CSV (UTF-8) |

---

## 🔄 Steps

**1. Create the database and table**
Created a `zepto` table with suitable data types (numeric for prices, integer for quantities, boolean for stock status).

CREATE TABLE zepto (
  sku_id SERIAL PRIMARY KEY,
  category VARCHAR(120),
  name VARCHAR(150) NOT NULL,
  mrp NUMERIC(8,2),
  discountPercent NUMERIC(5,2),
  availableQuantity INTEGER,
  discountedSellingPrice NUMERIC(8,2),
  weightInGms INTEGER,
  outOfStock BOOLEAN,
  quantity INTEGER
);

**2. Import the data**
Loaded the CSV with pgAdmin's import tool. The first import failed with a UTF-8 encoding error, which I fixed by saving the file as CSV UTF-8.

**3. Explore the data (EDA)**
- Counted total records and viewed sample rows
- Checked every column for null values
- Listed the distinct product categories
- Compared in-stock and out-of-stock products
- Found products that appear more than once as different SKUs

**4. Clean the data**
- Removed rows where MRP or the selling price was zero
- Converted `mrp` and `discountedSellingPrice` from paise to rupees

**5. Answer business questions**

| # | Question | Techniques |
|---|---|---|
| 1 | Which 10 products have the highest discount percentage? | `ORDER BY`, `LIMIT` |
| 2 | Which high-MRP products are out of stock? | Filtering |
| 3 | What is the potential revenue per category? | `SUM`, `GROUP BY` |
| 4 | Which products cost over ₹500 with a low discount? | Multiple filters |
| 5 | Which 5 categories offer the highest average discount? | `AVG`, `GROUP BY` |
| 6 | Which products give the best value per gram? | Calculated column |
| 7 | How do products split into Low, Medium and Bulk weight groups? | `CASE WHEN` |
| 8 | What is the total inventory weight per category? | `SUM`, `GROUP BY` |

Full code: [`zepto_SQL_data_analysis.sql`](zepto_SQL_data_analysis.sql)

---

## ✅ Results

**Data quality**
- [Number of rows removed because MRP or price was zero]
- [Any columns with null values]

**Key insights**
- [Top discounted products or categories, with the numbers]
- [Which high-value products are out of stock]
- [Categories with the highest potential revenue]
- [Which categories give the biggest discounts]
- [Best value-for-money products by price per gram]

**Recommendations**
- [e.g. restock high-MRP products that are out of stock first]
- [e.g. review discounts on categories that already earn high revenue]

---

## ▶️ How to Run

1. **Clone the repo**
   ```bash
   git clone https://github.com/[your-username]/[repo-name].git
   cd [repo-name]
   ```
2. **Create a database** in PostgreSQL (using pgAdmin or `psql`)
3. **Open `zepto_SQL_data_analysis.sql`**, which has the table creation, exploration, cleaning and analysis queries
4. **Import the dataset** into the `zepto` table (save the CSV as UTF-8 first if you get an encoding error)
5. **Run the queries** in order

---

## 🙏 Credits

Dataset: [Zepto Inventory Dataset on Kaggle](https://www.kaggle.com/datasets/palvinder2006/zepto-inventory-dataset).
---

## 📫 Contact

**Nandhini Balasubramaniam**
[LinkedIn](https://www.linkedin.com/in/nandhini-balu1/) · nandhinibalasubramaniam111@gmail.com
