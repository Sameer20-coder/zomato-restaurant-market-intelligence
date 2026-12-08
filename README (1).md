
# Zomato Restaurant Market Intelligence

An end-to-end data analytics project using Python, SQL and Power BI to identify restaurant market opportunities, evaluate competition, analyse customer engagement and develop data-driven business recommendations for the Bangalore restaurant market.

## Business Problem

A prospective restaurant owner wants to enter the Bangalore restaurant market but needs to determine the most suitable location, cuisine, pricing strategy and online ordering approach.

This project transforms historical restaurant data into actionable business insights to support market entry decisions.

## Project Objectives

- Analyse restaurant distribution across Bangalore.
- Evaluate customer ratings and engagement.
- Compare restaurants with and without online ordering.
- Identify potential market opportunities based on competition and customer ratings.
- Analyse cuisine distribution and pricing segments.
- Develop a data-driven restaurant market entry strategy.
- Build an interactive business intelligence dashboard.

## Tools and Technologies

| Tool | Application |
|---|---|
| Python | Data cleaning, transformation and analysis |
| Pandas and NumPy | Data manipulation and statistical calculations |
| Matplotlib and Seaborn | Exploratory data visualisation |
| SQL and SQLite | Business analysis and data validation |
| Power BI | Interactive dashboard development |
| Power Query | Data transformation |
| DAX | Business measures and KPIs |
| Google Colab | Analytical development environment |
| GitHub | Version control and project documentation |

## Dataset

The project uses the [Zomato Bangalore Restaurants dataset by Himanshu Poddar](https://www.kaggle.com/datasets/himanshupoddar/zomato-bangalore-restaurants), obtained from Kaggle, containing 51,717 original restaurant records.

Following data cleaning and deduplication, the analytical dataset contains 12,478 unique restaurants.

Key variables include restaurant location, cuisine, ratings, votes, online ordering availability and approximate cost for two people.

Additional information is available in the [dataset documentation](data/README.md).

## Project Workflow

1. Data collection and understanding
2. Data cleaning and preprocessing
3. Feature engineering
4. Exploratory data analysis
5. SQL business analysis
6. Advanced SQL and data quality validation
7. Relational data modelling
8. Power BI dashboard development
9. Market opportunity scoring
10. Business recommendations

## Market Overview

| Key Performance Indicator | Result |
|---|---:|
| Unique Restaurants | 12,478 |
| Average Customer Rating | 3.62 / 5 |
| Median Cost for Two | INR 400 |
| Online Ordering Adoption | 52.6% |
| Restaurants Offering Online Ordering | 6,560 |
| Restaurants Without Online Ordering | 5,918 |

## Power BI Dashboard

The two report pages are currently available as static screenshots on GitHub. A shareable interactive report link is not yet available.

### 1. Market Overview

The dashboard provides insights into restaurant distribution, customer ratings, online ordering adoption, customer engagement and cuisine distribution.

![Market Overview](dashboard/market_overview.png)

### 2. Market Opportunity Analysis

The second dashboard evaluates location-level competition, pricing segments and potential market opportunities.

Interactive filters allow users to explore locations, cuisines and price categories.

![Market Opportunities](dashboard/market_opportunities.png)

## Key Business Insights

### Online Ordering

| Metric | Online Ordering | No Online Ordering |
|---|---:|---:|
| Restaurant Count | 6,560 | 5,918 |
| Average Rating | 3.65 | 3.58 |
| Median Votes | 54 | 8 |
| Median Cost for Two | INR 400 | INR 350 |

Restaurants offering online ordering recorded 6.75 times the median customer votes of restaurants without online ordering.

This indicates an association between online ordering availability and higher recorded customer engagement.

### Location Analysis

Whitefield, Electronic City and BTM have among the highest concentrations of restaurants in the dataset, indicating substantial existing restaurant supply.

Lavelle Road, Church Street and Residency Road were identified as potential opportunities through location-level competition and rating analysis.

### Cuisine Analysis

North Indian, Chinese and South Indian cuisines have the largest recorded restaurant presence.

Cuisine-level analysis helps identify established market segments and potential opportunities for differentiation.

### Pricing Analysis

Restaurants were categorised into four pricing segments:

| Category | Cost for Two |
|---|---|
| Budget | Below INR 300 |
| Affordable | INR 300 to below 600 |
| Mid-range | INR 600 to below 1,000 |
| Premium | INR 1,000 and above |

The affordable segment has the largest restaurant presence in the dataset.

## Market Opportunity Scoring

A weighted scoring framework was developed to evaluate combinations of location, cuisine and price category.

| Factor | Weight |
|---|---:|
| Customer Rating | 40% |
| Customer Engagement | 30% |
| Lower Recorded Competition | 30% |

The framework uses normalised ratings, median customer votes and restaurant counts to calculate a relative opportunity score.

## Business Recommendation

The highest-ranked opportunity identified by the scoring framework was:

| Business Factor | Recommendation |
|---|---|
| Location | Lavelle Road |
| Cuisine | Salad |
| Restaurant Concept | Premium healthy-food restaurant |
| Price Segment | Premium |
| Indicative Cost for Two | INR 1,500 |
| Comparable Restaurants | 6 |
| Average Rating | 4.42 / 5 |
| Median Customer Votes | 1,939.5 |
| Opportunity Score | 95.71 / 100 |

### Recommended Market Entry Strategy

- Investigate Lavelle Road as a potential restaurant location.
- Explore a premium healthy-food concept featuring salads.
- Evaluate pricing around INR 1,500 for two people.
- Offer online ordering as part of the operating model.
- Conduct additional market research and financial feasibility analysis before committing to an investment.

## SQL Skills Demonstrated

- Data aggregation and filtering
- Conditional aggregation
- CASE WHEN statements
- Common Table Expressions (CTEs)
- Window functions
- ROW_NUMBER, RANK and DENSE_RANK
- SQL joins
- Median calculations
- Market opportunity ranking
- Python and SQL cross-validation

## Power BI Skills Demonstrated

- Power Query transformations
- Relational data modelling
- Fact and dimension tables
- Cuisine bridge table
- DAX measures
- KPI cards
- Interactive slicers
- Scatter plots
- Conditional formatting
- Business intelligence dashboard design

## Repository Structure

    zomato-restaurant-market-intelligence/
    |
    |-- dashboard/
    |   |-- market_overview.png
    |   |-- market_opportunities.png
    |   |-- README.md
    |
    |-- data/
    |   |-- README.md
    |
    |-- notebooks/
    |   |-- Zomato_Restaurant_Market_Analysis.ipynb
    |   |-- README.md
    |
    |-- sql/
    |   |-- restaurant_market_analysis.sql
    |   |-- README.md
    |
    |-- .gitignore
    |-- README.md

## How to Reproduce the Analysis

1. Download the original [Zomato Bangalore Restaurants dataset](https://www.kaggle.com/datasets/himanshupoddar/zomato-bangalore-restaurants) from Kaggle.
2. Download or clone this repository.
3. Open the [Python notebook](notebooks/Zomato_Restaurant_Market_Analysis.ipynb) in Google Colab.
4. Upload the original CSV dataset to the Colab session and ensure the notebook input path matches the uploaded file.
5. Run the notebook sequentially.
6. Generate the cleaned datasets and SQLite database.
7. Execute the [SQL analysis script](sql/restaurant_market_analysis.sql) using the generated SQLite database (`restaurant_market.db`).
8. View the [Power BI dashboard previews](dashboard/README.md). The interactive report is not currently included in the repository.

## Project Limitations

- The dataset represents historical market conditions.
- Customer votes and ratings are engagement proxies, not actual sales or revenue.
- Online ordering analysis identifies associations rather than causation.
- The opportunity scoring weights are analytical assumptions.
- The highest-ranked recommendation is based on only six comparable restaurants.
- The opportunity score is not a probability of business success.
- Additional research into operating costs, rental prices, customer demand and profitability is required.

## Conclusion

This project demonstrates how Python, SQL and Power BI can be combined to transform restaurant data into business intelligence.

The analysis provides a structured approach to evaluating market competition, customer engagement, pricing strategies and potential restaurant market entry opportunities.

## Author

Data Analytics Portfolio Project

Python | SQL | Power BI | Business Intelligence
