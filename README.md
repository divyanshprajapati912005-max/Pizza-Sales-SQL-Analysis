# Pizza Sales SQL Analysis

End-to-end SQL data analysis on 4 relational pizza sales tables covering **21,350 orders**, **49,574 pizzas sold**, and **$817,860.05 in revenue** across **2015** (`2015-01-01` to `2015-12-31`). The project uses **MySQL** to evaluate order trends, peak hours, size and category performance, and top-performing pizzas.

## Project Objective

Analyze one full year of transactional pizza sales data to identify:
- Core revenue, order volume, and daily demand KPIs
- Peak ordering hours, busiest weekdays, and monthly sales trends
- Revenue and quantity contribution across pizza sizes and categories
- Top-selling pizzas by quantity and top 3 revenue generators within each category

## Repository Structure

```text
Pizza-Sales-SQL-Analysis/
├── datasets/
│   ├── orders.csv
│   ├── order_details.csv
│   ├── pizzas.csv
│   └── pizza_types.csv
├── queries.sql
└── README.md
```

## Database Schema

All 4 CSV datasets are stored in the `datasets/` folder with 0 null values and 0 duplicate rows across tables:

| Table           | Rows    | Columns                                                | Primary / Foreign Keys    |
| :-------------  | ---:    | :--------------------------------------------------    | :-----------------          |
| `orders`        | 21,350  | `order_id`, `order_date`, `order_time`                             | **PK:** `order_id`             |
| `order_details` | 48,620  | `order_details_id`, `order_id`, `pizza_id`, `quantity` | **PK:** `order_details_id` \| **FK:** `order_id` → `orders`, `pizza_id` → `pizzas` |
| `pizzas`        | 96      | `pizza_id`, `pizza_type_id`, `size`, `price`           | **PK:** `pizza_id` \| **FK:** `pizza_type_id` → `pizza_types` |
| `pizza_types`   | 32      | `pizza_type_id`, `name`, `category`, `ingredients`     | **PK:** `pizza_type_id` |

## Key KPIs (2015)

| Metric | Value |
| :--- | :--- |
| **Total Orders** | 21,350 |
| **Total Pizzas Sold** | 49,574 |
| **Total Revenue** | $817,860.05 |
| **Average Order Value (AOV)** | $38.31 |
| **Average Pizzas per Order** | 2.32 |
| **Average Pizzas Ordered per Day** | ~138 (138.47 across 358 active days) |
| **Price Range** | $9.75 – $35.95 |
| **Highest-Priced Pizza** | The Greek Pizza (`XXL`) — $35.95 |

## Key Findings & Insights

### 1. Category Performance

| Category | Quantity Sold | Revenue | Revenue Share |
| :--- | ---: | ---: | ---: |
| Classic | 14,888 | $220,053.10 | 26.91% |
| Supreme | 11,987 | $208,197.00 | 25.46% |
| Chicken | 11,050 | $195,919.50 | 23.96% |
| Veggie | 11,649 | $193,690.45 | 23.68% |

### 2. Size Distribution

| Size | Quantity Sold | Quantity Share | Orders | Revenue |
| :--- | ---: | ---: | ---: | ---: |
| `L` | 18,956 | 38.24% | 12,736 | $375,318.70 |
| `M` | 15,635 | 31.54% | 11,159 | $249,382.25 |
| `S` | 14,403 | 29.05% | 10,490 | $178,076.50 |
| `XL` | 552 | 1.11% | 544 | $14,076.00 |
| `XXL` | 28 | 0.06% | 28 | $1,006.60 |

### 3. Top 5 Pizzas by Quantity Sold

1. **The Classic Deluxe Pizza** — 2,453 sold
2. **The Barbecue Chicken Pizza** — 2,432 sold
3. **The Hawaiian Pizza** — 2,422 sold
4. **The Pepperoni Pizza** — 2,418 sold
5. **The Thai Chicken Pizza** — 2,371 sold

### 4. Top 3 Revenue-Generating Pizzas per Category

*(Calculated by joining `order_details`, `pizzas`, and `pizza_types`, rounding revenue to the two decimal place, and ranking within each category via `RANK() OVER (PARTITION BY category ORDER BY revenue DESC)`)*

| Category | #1 (Revenue) | #2 (Revenue) | #3 (Revenue) |
| :--- | :--- | :--- | :--- |
| **Chicken** | The Thai Chicken Pizza ($43,434) | The Barbecue Chicken Pizza ($42,768) | The California Chicken Pizza ($41,410) |
| **Classic** | The Classic Deluxe Pizza ($38,180) | The Hawaiian Pizza ($32,273) | The Pepperoni Pizza ($30,162) |
| **Supreme** | The Spicy Italian Pizza ($34,831) | The Italian Supreme Pizza ($33,477) | The Sicilian Pizza ($30,940) |
| **Veggie** | The Four Cheese Pizza ($32,266) | The Mexicana Pizza ($26,781) | The Five Cheese Pizza ($26,066) |

### 5. Time & Demand Trends

- **Peak Hours (by orders):** 12:00 PM (2,520), 1:00 PM (2,455), and 6:00 PM (2,399)
- **Busiest Weekdays (by orders):** Friday (3,538), Thursday (3,239), and Saturday (3,158)
- **Top Months (by revenue):** July ($72,557.90 \| 1,935 orders), May ($71,402.75 \| 1,853 orders), and March ($70,397.10 \| 1,840 orders)
- **Lowest Month (by revenue):** October ($64,027.60 \| 1,646 orders)

## Business Recommendations

- **Staff for Peak Windows:** Prioritize kitchen and delivery capacity during the lunch rush (**12:00–2:00 PM**), early dinner (**6:00 PM**), and **Thursday–Saturday** evenings.
- **Optimize Size Offerings:** Large (`L`) drives 38.24% of volume and the highest revenue, while `XL` (1.11%) and `XXL` (0.06%) represent very small demand—consider evaluating whether maintaining `XL`/`XXL` inventory is cost-effective.
- **Boost Off-Peak Revenue:** Run targeted weekday or combo promotions around slower periods such as **October** using top crowd-pleasers like **The Classic Deluxe Pizza** and **The Thai Chicken Pizza**.

## SQL Concepts & Tools Used

- **Database:** MySQL (MySQL Workbench)
- **SQL Techniques:** Multi-table `JOIN`s, `GROUP BY` aggregations (`SUM`, `ROUND`), nested subqueries, and window functions (`RANK() OVER (PARTITION BY ... ORDER BY ...)`)
- **Version Control:** GitHub

## Author

**Divyansh Prajapati**
