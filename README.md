### E-commerce Sales Analysis (SQL)

### Overview:

This project analyzes an e-commerce retail dataset (~500k transactions) using SQL to extract meaningful business insights, including revenue trends, top-performing products, and country-level performance.

### Objectives:
 • Analyze overall sales performance
 
 • Identify top products by revenue
 
 • Compare country-level contributions
 
 • Explore key markets outside the UK

### Tools & Technologies:
 • PostgreSQL (pgAdmin)
 
 • SQL (aggregation, filtering, grouping, CASE)

### Data Cleaning:
 • Removed invalid transactions (quantity <= 0, unitprice <= 0)
 
 • Excluded non-product entries (POSTAGE, DOTCOM POSTAGE, Manual)
 
 • Standardized country names (EIRE → Ireland)

### Key Insights:
 • The United Kingdom generates the majority of total revenue (~90%)

 • “REGENCY CAKESTAND 3 TIER” is the top revenue-generating product
 
 • Germany is the strongest market outside the UK
 
 • Decorative and gift-related products dominate sales

### Conclusion:

- This project demonstrates how SQL can be used to transform raw transactional data into actionable business insights.
