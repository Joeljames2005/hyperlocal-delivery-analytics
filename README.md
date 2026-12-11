# Hyperlocal Delivery Performance & Operations Analytics

## Project Overview

An end-to-end data analytics project analysing 50,000 synthetic hyperlocal delivery orders to understand delivery delays, evaluate operational performance and develop data-driven business recommendations.

This project demonstrates the practical application of Excel, SQL, Python and Power BI throughout the data analytics lifecycle.

## Business Objectives

- Evaluate delivery performance against a 30-minute delivery target.
- Identify factors associated with delivery delays.
- Analyse delivery performance during peak hours.
- Evaluate the relationship between weather and delivery performance.
- Analyse preparation time and delivery distance.
- Compare store and customer area performance.
- Identify customer demand patterns.
- Evaluate customer satisfaction.
- Recommend strategies to improve operational efficiency.

## Tools and Technologies

| Tool | Purpose | Status |
|---|---|---|
| Microsoft Excel | Data cleaning, analysis and dashboard creation | Completed |
| Microsoft SQL Server | Data cleaning and business analysis | Completed |
| SQL Server Management Studio (SSMS) | SQL query execution and database management | Completed |
| Python and Pandas | Exploratory data analysis | Upcoming |
| Power BI | Interactive dashboard and reporting | Upcoming |
| GitHub | Version control and project documentation | Ongoing |

## Dataset Overview

- Total records: 50,000
- Dataset type: Synthetic
- Original columns: 15
- Delivery target: 30 minutes
- Number of stores: 10
- Number of customer areas: 12
- Analysis period: January to December 2025
- Duplicate order IDs: 0
- Missing customer ratings: 1,240

## Key Performance Indicators

| Metric | Result |
|---|---:|
| Total Orders | 50,000 |
| Completed Orders | 48,760 |
| On-Time Orders | 12,255 |
| Delayed Orders | 36,505 |
| Cancelled Orders | 1,240 |
| On-Time Delivery Rate | 25.13% |
| Delayed Delivery Rate | 74.87% |
| Cancellation Rate | 2.48% |
| Average Delivery Time | 36.06 minutes |
| Average Preparation Time | 12.38 minutes |
| Average Delay | 7.27 minutes |
| Average Delivery Distance | 4.97 km |
| Average Order Value | 403.92 |
| Average Customer Rating | 4.18/5 |

Delivery performance rates and operational averages are calculated using completed orders. Average delay includes zero delay for on-time orders. Cancellation rate is calculated using all orders.

## Excel Analysis

The Excel phase focused on data preparation, exploratory analysis and dashboard development.

### Raw Data

The original dataset used for delivery performance analysis, including order information, store details, delivery distance, preparation time, weather conditions and customer ratings.

### Data Analysis

- Data cleaning and validation
- Missing value identification
- Duplicate detection
- Calculated columns
- Pivot tables
- Business KPI calculations
- Operational performance analysis

### Dashboard

An Excel dashboard presenting delivery performance, operational metrics and key business insights through charts and visualizations.

## SQL Analysis

The SQL phase involved importing, validating, cleaning and analysing 50,000 delivery records using Microsoft SQL Server and SSMS.

A separate clean analytical table was created to preserve the original staging data.

### Data Cleaning and Validation

- Database and table creation
- CSV data import
- Removal of unnecessary records
- Duplicate order identification
- Missing value analysis
- Data type conversion
- Numerical range validation
- Date and time conversion
- Clean analytical table creation
- Cross-validation with Excel results

### SQL Concepts Applied

- SELECT, WHERE and DISTINCT
- GROUP BY and HAVING
- ORDER BY
- COUNT, SUM, AVG, MIN and MAX
- CAST, TRY_CAST and CONVERT
- CASE WHEN
- Conditional aggregation
- Date and time functions
- Common Table Expressions (CTEs)
- Window functions
- DENSE_RANK()
- Running totals

### Business Analysis

Completed 20 SQL business analysis queries covering:

- Overall business KPIs
- On-time and delayed delivery rates
- Average delivery and preparation times
- Peak-hour performance
- Weather conditions
- Store performance and ranking
- Customer area performance
- Delivery distance segmentation
- Preparation time segmentation
- Customer satisfaction
- Monthly order trends
- Hourly demand patterns
- Day-of-week performance
- Cumulative order analysis

## Key Business Insights

### 1. Peak-Hour Performance

| Period | On-Time Rate | Average Delivery Time |
|---|---:|---:|
| Non-Peak Hours | 51.30% | 30.10 min |
| Peak Hours | 12.94% | 38.83 min |

Peak-hour deliveries take approximately 8.73 minutes longer on average than non-peak deliveries.

### 2. Weather and Delivery Performance

| Weather | On-Time Rate |
|---|---:|
| Clear | 32.52% |
| Cloudy | 28.41% |
| Fog | 21.56% |
| Rain | 13.12% |
| Heavy Rain | 5.23% |

Adverse weather conditions are associated with lower on-time delivery rates.

### 3. Store Performance

- Best-performing store: ST001, with a 36.56% on-time delivery rate.
- Lowest-performing store: ST010, with a 12.75% on-time delivery rate.
- ST010 has an average preparation time of 15.67 minutes, compared with 9.50 minutes for ST001.

### 4. Delivery Distance

| Distance Category | Delayed Rate |
|---|---:|
| Short (up to 3 km) | 49.95% |
| Medium (above 3 km, up to 6 km) | 74.28% |
| Long (above 6 km) | 92.92% |

Longer delivery distances are associated with higher delay rates.

### 5. Preparation Time

| Preparation Category | Delayed Rate |
|---|---:|
| Fast (up to 10 min) | 50.06% |
| Moderate (above 10 min, up to 15 min) | 79.62% |
| Slow (above 15 min) | 95.30% |

Longer preparation times are strongly associated with poorer delivery performance.

### 6. Customer Satisfaction

| Delivery Status | Average Rating |
|---|---:|
| On Time | 4.66/5 |
| Delayed | 4.02/5 |

Delayed orders receive lower customer ratings on average.

### 7. Customer Area Performance

| Customer Area | Delayed Rate |
|---|---:|
| Electronic City | 95.79% |
| Yelahanka | 94.12% |
| Whitefield | 88.50% |
| Hebbal | 86.74% |
| Marathahalli | 82.27% |

Electronic City has the highest delayed delivery rate among the 12 customer areas.

### 8. Order Demand Patterns

- The busiest ordering hour is 7 PM, with 6,728 orders.
- January recorded the highest monthly order volume of 4,374 orders.
- Weekend on-time delivery rates are lower than weekday rates.
- Evening hours account for a substantial share of total order demand.

## Business Recommendations

- Evaluate additional staffing and delivery capacity during peak hours.
- Investigate store preparation bottlenecks.
- Evaluate a preparation time target of 10 minutes.
- Optimize delivery zones and store allocation.
- Introduce weather-adjusted delivery time estimates.
- Prioritize delivery personnel safety during adverse weather.
- Benchmark underperforming stores against better-performing stores.
- Evaluate additional fulfilment capacity in high-delay customer areas.
- Monitor customer satisfaction alongside delivery performance KPIs.

## Conclusion

This project demonstrates my ability to transform raw data into meaningful business insights using Microsoft Excel and SQL.

The analysis identifies preparation time, delivery distance, peak-hour demand and weather conditions as important factors associated with delivery performance.

The upcoming Python and Power BI phases will extend the analysis through exploratory data analysis, statistical visualization and interactive business intelligence reporting.

## Project Status

**In Progress**

- [x] Dataset preparation
- [x] Excel data cleaning
- [x] Excel exploratory data analysis
- [x] Excel dashboard creation
- [x] SQL database creation
- [x] SQL data cleaning
- [x] SQL business analysis
- [x] Advanced SQL analysis
- [x] Excel and SQL numerical cross-validation
- [ ] Python data cleaning
- [ ] Python exploratory data analysis
- [ ] Python data visualization
- [ ] Power BI dashboard
- [ ] Final business report
- [ ] Final portfolio documentation

This repository is regularly updated as each stage of the project is completed.

## Disclaimer

This project uses synthetic data for educational and portfolio purposes. The findings represent observed associations within the dataset and do not establish causal relationships or reflect the actual performance of any delivery company.
