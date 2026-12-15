# Mountainland Ski Sales Analysis

## Project Overview

For this project, I used SQL to explore historical sales data and compare online stores with brick-and-mortar locations.



While exploring the data, I noticed that the two stores with the most units sold were both online. That caught my attention, so I looked more closely at how online and physical stores compared in sales, gross profit, and product demand.

## Tools Used

- SQLite — The database used to store and query the data.
- DBeaver — Used to explore the database and run SQL queries.
- GitHub — Used to document the project and track changes.
- Grammarly — Used to check spelling, grammar, and phrasing.

## Dataset

My instructor provided the Mountainland Ski database for this project. It includes sales data from January 2024 through September 2026.

I used the following tables in my analysis.

| Table        | Description                            | Records |
| ------------ | -------------------------------------- | ------- |
| stores       | Store information and locations        | 215     |
| products     | Product information and categories     | 2,458   |
| weekly_sales | Weekly sales and financial information | 11,869  |

### Table Relationships

- The stores and weekly_sales tables are linked by store_id, while products and weekly_sales are linked by sku_id.
- These links let me connect each sales record to the store and product involved.

## Data Quality

I checked for duplicate store IDs and missing values in the main sales fields before starting the analysis.

I found no duplicate store IDs.

## Analysis and Findings

### 1. Individual Store Performance

I started by looking at how many units each store sold and the gross profit it generated.

The top three stores by units sold were:

- Summit Ridge Online — 397 units
- Backcountry — 370 units
- Christy Sports - Austin — 279 units

The top two were both online stores, so I decided to take a closer look at online sales.

### 2. Gross Profit by Location

Next, I grouped stores by state to see where gross profit was highest.

Utah led with $310,010.66 in gross profit, followed by Colorado at $221,364.67. Utah also had the most physical stores, which could help explain its higher total.

### 3. Online Percentage of Total Gross Profit

I used a subquery to find what share of the company’s total gross profit came from online stores.

- Total gross profit — $2,372,536.26
- Online gross profit — $63,439.19
- Online share — 2.67%
- Physical store share — 97.33%
- \
- Although the two top-selling individual stores were online, online sales made up only a small share of total gross profit.

### 4. Average Gross Profit per Store

Since there are far fewer online stores than physical ones, I compared average gross profit per store rather than total profit alone.



\*



On average, an online store generated about 2.93 times the gross profit of a physical store.

### 5. Product Category Performance

I also compared sales by product category to see whether customers bought different things online and in physical stores.

| Category    | Online Units | Physical Units |
| ----------- | ------------ | -------------- |
| Base Layers | 241          | 8,400          |
| Accessories | 227          | 7,525          |
| Gloves      | 81           | 6,418          |

Base Layers and Accessories were the most popular categories for both types of store. Gloves made up a larger share of sales in physical stores than online.

### 6. Gross Profit per Unit Sold

To compare the profit earned on each sale, I calculated gross profit per unit sold.

| Store Type       | Gross Profit per Unit |
| ---------------- | --------------------- |
| Online           | $82.71                |
| Brick-and-Mortar | $75.54                |

Online stores earned about $7.17 more gross profit per unit than physical stores.

## Unexpected Findings

What surprised me most was the contrast: the two top-selling stores were online, but online sales accounted for just 2.67% of total gross profit. At the same time, online stores had higher average gross profit per store and per unit sold.

## Limitations

The dataset includes just two online stores, compared with 213 physical locations. With so few online stores to compare, it’s hard to know whether additional ones would perform similarly.



The data also doesn’t include all operating expenses, so gross profit alone can’t show which channel is more profitable after costs.

## Conclusion

Physical stores still account for most of the company’s gross profit. However, online stores earned more gross profit per store on average and per unit sold, so online growth may be worth exploring.



Before drawing a firm conclusion, I’d want to look at operating costs, seasonal sales, inventory, and customer buying patterns. That could help show whether expanding online would actually pay off.