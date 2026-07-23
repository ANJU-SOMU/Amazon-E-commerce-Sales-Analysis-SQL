# Amazon E-Commerce Sales Analysis using SQL


---


## Project Overview

This project analyzes Amazon E-Commerce sales data using SQL in MySQL Workbench to uncover valuable insights. The analysis follows a structured workflow, beginning with data exploration and quality checks, followed by sales,  product, fulfilment, shipping, and customer analysis. The objective is to transform raw transactional data into meaningful business insights that can support data-driven decision-making. Through SQL queries, the project identifies sales trends, high-performing product categories, operational efficiency, shipping patterns, and customer segment contributions.


---


## Project Objectives

- Explore and understand the Amazon E-Commerce sales dataset.
- Perform data cleaning, data quality checks, and identify missing or inconsistent values.
- Analyze overall sales performance and revenue trends.
- Analyze shipping performance across different states, cities, and service levels.
- Identify top-performing product categories and products.
- Evaluate fulfilment methods and courier performance.
- Compare B2B and B2C customer orders.
- Generate business insights to support data-driven decision-making.


---


## Dataset Description


This project uses the **Amazon Sale Report** dataset from the Kaggle dataset **"Unlock Profits with E-Commerce Sales Data"**. The dataset contains Amazon e-commerce order records, including order details, product information, fulfilment methods, shipping details, customer type, and sales amounts. The dataset was cleaned before being imported into **MySQL Workbench** for data exploration, analysis, and business insight generation.

> **Note:** The cleaned dataset used in this project is not included in this repository because it exceeds GitHub's web upload size limit. The original dataset can be downloaded from Kaggle:
>
> https://www.kaggle.com/datasets/thedevastator/unlock-profits-with-e-commerce-sales-data


### Dataset Summary


| Attribute | Details |
|-----------|---------|
| **Dataset** | Amazon Sale Report | 
| **Source** | Kaggle |
| **File Name** | Amazon Sale Report Cleaned.csv |
| **Total Records** | 128,976 |
| **Total Columns** | 23 |
| **Tool Used** | MySQL Workbench | 

### Key Columns

- `order_id`	
- `date`
- `status`
- `fulfilment`	
- `sales_channel` 	
- `ship_service_level`	
- `category`
- `sku`
- `asin`
- `size`
- `style`	
- `qty`
- `amount`	
- `ship-city`	
- `ship-state`		
- `ship-country`	
- `courier_status`	
- `b2b`	

### Data Preparation

Before importing the dataset into MySQL, the following preparation steps were performed:

- Removed unnecessary columns.
- Saved the cleaned dataset as Amazon Sale Report Cleaned.csv.
- Imported the cleaned CSV into MySQL using `LOAD DATA LOCAL INFILE`.
- Verified successful import by checking row counts and previewing the data.


---


## SQL Analysis Workflow

The analysis was performed in eight structured stages:


1. Data Exploration

2. Data Cleaning & Quality Check

3. Sales Analysis

4. Product Analysis

5. Fulfilment Analysis

6. Shipping Analysis

7. Customer Analysis

8. Business Insights


Each section focuses on answering specific business questions using SQL aggregation, filtering, sorting, and grouping techniques.


### Techniques Used

- SELECT

- WHERE

- GROUP BY

- ORDER BY

- COUNT()

- SUM()

- AVG()

- ROUND()

- DISTINCT

- LIMIT

- Aggregate Functions


---

## Results & Key Insights

The SQL analysis identified several important trends related to sales performance, product demand, fulfilment operations, shipping patterns, and customer types. These findings can help improve inventory planning, operational efficiency, and business decision-making.


### Sales Performance

#### Business Question: How is the business performing?

![Total Sales Revenue](https://raw.githubusercontent.com/ANJU-SOMU/Amazon-E-commerce-Sales-Analysis-SQL/main/Outputs/S3.%20Sales%20Analysis%20Outputs/3.1%20Total%20Sales%20Revenue%20OP.png)

*Figure 1: SQL query output showing total sales revenue.*

#### Key Findings


- Total Revenue generated was **₹78.59 million**.

- The business processed **128,975 orders**.

- The Average Order Value (AOV) was **₹609.36**.


#### Business Insight

The business demonstrates strong overall sales performance, generating approximately **₹78.6 million** in revenue from nearly **129 thousand orders**. An average order value of **₹609.36** indicates that customers typically spend around ₹600 per transaction, suggesting healthy purchasing behaviour.
These metrics provide a solid baseline for evaluating future sales trends, product performance, and customer purchasing patterns.



### Product Performance

#### Business Question: Which product category drives business growth?

![Revenue by Product Category](https://raw.githubusercontent.com/ANJU-SOMU/Amazon-E-commerce-Sales-Analysis-SQL/main/Outputs/S4.%20Product%20Analysis%20Outputs/4.7%20Revenue%20by%20Product%20Category%20OP.png)

*Figure 2: SQL query output showing revenue by product category.*

#### Key Findings


- **Set** is the strongest-performing product category, generating the highest revenue (₹39.20M), the highest number of orders (50,284), and the highest quantity sold (45,289 units).

- **Kurta** closely follows, contributing ₹21.30M in revenue with nearly the same order volume and quantity sold as Sets, indicating consistently high customer demand.

- **Western Dress** ranks third across revenue, orders, and quantity sold but performs significantly below the top two categories.

- Remaining product categories contribute only a small share of total sales, suggesting that customer demand is heavily concentrated in Sets and Kurtas.


#### Business Insight

The business is primarily driven by **Set** and **Kurta** products, which consistently outperform all other categories across revenue, order volume, and units sold. These categories should remain the primary focus for inventory planning, marketing campaigns, and promotional activities. Lower-performing categories may require targeted promotions or portfolio optimization to improve their contribution to overall sales.



### Fulfilment Performance

#### Business Question: How effective is the fulfilment process in delivering customer orders?

![Revenue by Fulfilment Method](https://raw.githubusercontent.com/ANJU-SOMU/Amazon-E-commerce-Sales-Analysis-SQL/main/Outputs/S5.%20Fulfilment%20Analysis%20Outputs/5.2%20Revenue%20by%20fulfilment%20method%20OP.png)

*Figure 3: SQL query output showing revenue by fulfilment method.*

#### Key Findings


- Amazon Fulfilment handled **89,698 orders**, more than twice the Merchant fulfilment volume (**39,277 orders**).

- Amazon Fulfilment generated approximately **₹54.32 million** in revenue, accounting for nearly **69% of total sales revenue**.

- Merchant Fulfilment contributed **₹24.27 million**, representing around **31% of total revenue**.

- The majority of customer orders (**109,487 orders**) were successfully shipped.

- Only a relatively small number of orders remained **Unshipped (6,872)** or were **Cancelled (5,935)**.

- A notable number of records (**6,681 orders**) have an unknown courier status, indicating incomplete shipment tracking information.


#### Business Insight

The fulfilment process appears to be operating efficiently, with Amazon Fulfilment managing the majority of both order volume and revenue. Most customer orders progress successfully to shipment, suggesting a reliable fulfilment workflow. However, the presence of cancelled, unshipped, and unknown courier status orders highlights opportunities to improve operational visibility and reduce fulfilment exceptions.

 

### Shipping Performance

#### Business Question: Which locations receive the highest order volumes, and what shipping service level is most commonly used?
![Top States by Orders](https://raw.githubusercontent.com/ANJU-SOMU/Amazon-E-commerce-Sales-Analysis-SQL/main/Outputs/S6.%20Shipping%20Analysis%20Outputs/6.1%20Top%2010%20states%20by%20order%20OP.png)![Top States by Orders](Outputs/S6. Shipping Analysis Outputs/6.1 Top 10 states by order OP.png)

*Figure 4: SQL query output showing Top States by Order.*

#### Key Findings


- Maharashtra recorded the highest number of customer orders (22,260), followed by Karnataka (17,326) and Tamil Nadu (11,483).

- Bengaluru was the leading destination city with 11,898 orders, followed by Hyderabad (9,125) and Mumbai (7,122).

- Customer demand is concentrated in major metropolitan cities, indicating stronger sales in urban markets.

- Expedited shipping was used for 88,615 orders, accounting for approximately 69% of all shipments.

- Standard shipping handled 40,360 orders, representing the remaining 31% of deliveries.


#### Business Insight

Customer demand is heavily concentrated in large metropolitan regions, particularly Maharashtra, Karnataka, Bengaluru, and Hyderabad. The strong preference for Expedited shipping suggests that customers value faster delivery services, making it the primary shipping method. These high-demand regions should remain a priority for inventory allocation and logistics planning to maintain delivery efficiency and customer satisfaction.



### Customer Analysis 

#### Business Question: Which customer segment contributes more to the business?

![B2B vs B2C Revenue](https://raw.githubusercontent.com/ANJU-SOMU/Amazon-E-commerce-Sales-Analysis-SQL/main/Outputs/S7.%20Customer%20Analysis%20Outputs/7.2%20Revenue%20by%20cust%20type%20b2b%20OP.png)

*Figure 5: SQL query output showing the most contributing customer type.*

#### Analysis Performed

- Compared order volumes between B2B and B2C customers.

- Compared total revenue generated by each customer segment.

#### Key Findings

- B2C customers placed **128,104 orders**, accounting for more than 99% of all orders.

- B2B customers placed only **871 orders**, contributing less than 1% of total order volume.

- B2C customers generated **₹78.0 million** in revenue, significantly outperforming the B2B segment.

- B2B customers contributed **₹0.59 million** in revenue, representing only a small fraction of total sales.

#### Business Insight

The business is heavily dependent on the B2C customer segment, which drives nearly all orders and revenue. While the B2B segment currently contributes minimally, it presents an opportunity for future growth if the company chooses to expand its wholesale or enterprise customer base.

---

## Conclusion

The findings demonstrate how SQL can be used to answer business questions and support data-driven decisions related to inventory planning, operational efficiency, shipping strategy, and customer segmentation.

---

## Repository Structure

```text
Amazon-E-commerce-Sales-Analysis-SQL
│
├── Outputs
│   ├── S1. Data Exploration Outputs
│   ├── S2. Data Cleaning and Quality Check Outputs
│   ├── S3. Sales Analysis Outputs
│   ├── S4. Product Analysis Outputs
│   ├── S5. Fulfilment Analysis Outputs
│   ├── S6. Shipping Analysis Outputs
│   └── S7. Customer Analysis Outputs
│
├── SQL Scripts
│   ├── 01_database_setup.sql
│   └── 02_amazon_sales_analysis.sql
│
└── README.md
```
---

## Author

**Anju Somu**

Aspiring Data Analyst 

