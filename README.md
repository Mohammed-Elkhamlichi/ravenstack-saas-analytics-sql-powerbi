# RavenStack — SaaS Business Analytics

An end-to-end data analytics project exploring the business performance of a fictional SaaS company using **PostgreSQL and Power BI**. The project transforms raw business data into meaningful insights to support better decision-making across customer acquisition, subscriptions, revenue, churn, product engagement, and customer support.

## Project Objectives

The main objective is to analyze RavenStack's business performance, identify trends, uncover potential risks, and translate data into actionable business recommendations.

Key areas of analysis include:

- **Subscription Performance:** Analyze subscription growth, plan distribution, and billing patterns.
- **Revenue Analysis:** Examine Monthly Recurring Revenue (MRR), Annual Recurring Revenue (ARR), and revenue trends.
- **Customer Acquisition:** Evaluate customer growth, acquisition sources, and customer segments.
- **Churn & Retention:** Investigate churn patterns, reasons, reactivation, and potential retention risks.
- **Product Engagement:** Explore feature adoption, usage activity, and product errors.
- **Customer Support:** Analyze ticket volume, response times, resolution performance, and satisfaction.

## Tools & Technologies

- **PostgreSQL** — Data exploration, cleaning, transformation, and analysis.
- **SQL** — Joins, CTEs, aggregations, window functions, and analytical queries.
- **Power BI** — Interactive dashboards, data visualization, and business reporting.
- **Git & GitHub** — Version control and project documentation.

## Dataset

The project uses the **RavenStack: Synthetic SaaS Dataset**, created by River @ Rivalytics.

The dataset contains interconnected business records covering:

- Customer accounts
- Subscriptions
- Churn events
- Feature usage
- Customer support tickets

The dataset is synthetic and intended for educational and analytical purposes.

**Dataset source:** [KAGGLE.COM](https://www.kaggle.com/datasets/rivalytics/saas-subscription-and-churn-analytics-dataset/data)

## Analytical Approach

The project follows an end-to-end analytical workflow:

1. **Data Understanding:** Inspect the dataset, identify table relationships, and understand data structures.
2. **Data Quality Assessment:** Investigate missing values, duplicates, inconsistencies, and relationship integrity.
3. **Data Preparation:** Clean and transform data where necessary.
4. **Exploratory Data Analysis:** Identify patterns, trends, and relationships across business metrics.
5. **Advanced Analysis:** Apply SQL analytical techniques to investigate business performance.
6. **Business Intelligence:** Build interactive Power BI dashboards to communicate findings.
7. **Business Recommendations:** Translate analytical findings into practical recommendations.

## Analysis Modules

| Module | Focus Area | Deliverables | Status |
| :--- | :--- | :--- | :--- |
| **[01. Change Over Time Analysis](/03_Advanced_Analysis/01_Change_Over_Time/README.md)** | Month-over-month evolution across subscription acquisition, active MRR/ARR, plan & billing mix, cancellations & lost revenue, account signups & seat footprint, feature usage, and support activity (Jan 2023 – Dec 2024). | 7 PostgreSQL Reporting Views, 7-Page Power BI Dashboard, Executive Findings & Recommendations | Completed |

## Project Status

**Active — Module 1 Completed**

The **Change Over Time Analysis** (PostgreSQL views, 7-page Power BI dashboard, and business recommendations) is completed and documented. Additional deep-dive modules (cohort retention, churn root-cause segmentation, and account-level LTV) are planned next.

---

_This is an independent portfolio project developed for learning and demonstrating practical data analytics skills._