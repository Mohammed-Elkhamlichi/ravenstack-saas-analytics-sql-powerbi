# Change Over Time Analysis

## Objective

_Analyze the month-over-month evolution of RavenStack's key SaaS business metrics to identify growth trends, performance fluctuations, and potential business risks. Evaluate customer acquisition, recurring revenue (MRR and ARR), subscription activity, customer churn, product engagement, and customer support activity to understand business performance over time, detect emerging patterns, and generate actionable insights that support data-driven decisions._

## Analysis Scope & Business Questions

### 1. Monthly Subscription Acquisition

- **Business Question:** How many new subscriptions and accounts does RavenStack acquire each month, how much new MRR do they generate, and how does acquisition evolve over time?
- **SQL Analysis:** [View SQL Query](./sql/01_Monthly_Subscription_acquisition.sql)
- **SQL View:** `reporting.vw_monthly_subscription_acquisition`

- **Key Metrics:**
    - New Subscriptions
    - New Subscribing Accounts
    - New MRR
    - Month-over-Month Growth (%)

- **Power BI Dashboard**
    - ![View Dashboard Screenshot](./Images/01_Monthly_Subscription_Acquisition.png)

    - [Download Power BI Report](./Power_BI/RavenStack_Change_Over_Time.pbix)

- **Key Findings:**
    - RavenStack recorded **5,000** new subscriptions and **2,935** monthly active subscribing accounts from Jan 2023 to Dec 2024 _(across **500** unique accounts, as individual accounts can add new subscriptions across multiple months)_.
    - Total New MRR generated across the 24-month period reached **$11.34M**.
    - Monthly subscription acquisition followed a strong upward trend, growing from **3** subscriptions in Jan 2023 to **953** in Dec 2024.
    - Monthly New MRR scaled considerably over time, reaching **$2.27M** in Dec 2024.
    - Subscription acquisition ended the period with a latest month-over-month growth rate of **55.72%** (following early volatility in 2023).

- **Business Implications:**
    - **Marketing & Growth:** Investigate the primary drivers behind the sharp late-2024 acceleration (such as acquisition channels, pricing changes, or sales initiatives) to replicate those wins in 2025.
    - **Sales & Product:** Leverage repeat expansion behavior by offering multi-subscription bundles during onboarding, as the **500** unique accounts generated **5,000** total subscriptions.
    - **Customer Success & Finance:** Monitor cohort retention and early support ticket volume for Q4 2024 cohorts (**953** new subscriptions in Dec 2024 alone) to ensure rapid acquisition translates into long-term recurring revenue rather than early churn.

- **Status:** _Completed_

### 2. Monthly Active Recurring Revenue

- **Business Question:** How do active accounts, Monthly Recurring Revenue (MRR), and Annual Recurring Revenue (ARR) evolve month over month?
- **SQL File:** [Monthly Active MRR & ARR](./sql/02_Monthly_Active_MRR_ARR.sql)
- **Key Metrics:**
    - Active Accounts
    - Active Subscriptions
    - Active MRR
    - Active ARR
- **Power BI Dashboard**
    - ![View Dashboard Screenshot](./Images/02_Monthly_Active_MRR_ARR.png)

    - [Download Power BI Report](./Power_BI/RavenStack_Change_Over_Time.pbix)

- **Key Findings:**
    - RavenStack recorded **500** active accounts and **4,514** active subscriptions from Jan 2023 to Dec 2024.
    - Total Active MRR generated reached **$10.16M** in Dec 2024.
    - Total Active ARR generated reached **$121.92M** in Dec 2024.

- **Business Implications:**
    - **Customer Success & Retention:** Shift priority toward proactive account health monitoring and renewal protection, as all **500** accounts in the customer base are already active and represent the core recurring revenue foundation.
    - **Product & Account Management:** Analyze which plan tiers and add-ons drive the **4,514** active subscriptions (~9 per account) to build multi-subscription bundles that strengthen expansion and reduce downgrade risk.
    - **Revenue Operations & Finance:** Investigate the **486-subscription difference** between cumulative new subscriptions (**5,000**) and ending active subscriptions (**4,514**) in a dedicated churn analysis to safeguard the **$121.92M** ARR run rate.

- **Status:** Completed

### 3. Subscription Plan & Billing Mix

- **Business Question:** How does the distribution of new subscriptions and recurring revenue change across subscription plans (Basic, Pro, Enterprise) and billing frequencies (Monthly vs. Annual)?
- **SQL File:** [Subscription Plan & Billing Mix](./sql/03_Monthly_Plan_Billing_Mix.sql)
- **Key Metrics:**
    - New Subscriptions by Plan
    - New MRR by Plan
    - Subscription Mix (%)
    - Billing Frequency Distribution
- **Power BI Dashboard**
    - ![View Dashboard Screenshot](./Images/03_Monthly_Plan_Billing_Mix.png)

    - [Download Power BI Report](./Power_BI/RavenStack_Change_Over_Time.pbix)

- **Key Findings:**
- **Business Implications:**
- **Status:** In Progress

### 4. Monthly Subscription Cancellations & Lost Revenue

- **Business Question:** How many subscriptions are cancelled each month, how many accounts experience cancellations, and how much recurring revenue is lost?
- **SQL File:** [Monthly Subscription Cancellations & Lost Revenue](./sql/04_Monthly_Cancellations_Lost_Revenue.sql)
- **Key Metrics:**
    - Cancelled Subscriptions
    - Accounts With Cancellations
    - Lost MRR
    - Lost ARR
    - Month-over-Month Change in Lost MRR (%)
- **Status:** In Progress

### 5. Monthly Account Signups & Seat Footprint

- **Business Question:** How do new account registrations and their initial seat allocations evolve over time?
- **SQL File:** [Monthly Account Signups & Seat Footprint](./sql/05_Monthly_Account_Seat_Footprint.sql)
- **Key Metrics:**
    - New Account Signups
    - Total Initial Seats
    - Average Initial Seats per Account
- **Status:** In Progress

### 6. Monthly Product Feature Usage

- **Business Question:** How does product usage evolve over time, and which features generate the highest engagement across active subscriptions?
- **SQL File:** [Monthly Product Feature Usage](./sql/06_Monthly_Feature_Usage.sql)
- **Key Metrics:**
    - Total Feature Usage
    - Active Subscriptions Using Features
    - Usage by Feature
    - Average Usage Per Subscription
- **Status:** In Progress

### 7. Monthly Customer Support Activity

- **Business Question:** How does customer support demand evolve over time, particularly regarding total ticket volume and high-severity issues?
- **SQL File:** [Monthly Customer Support Activity](./sql/07_Monthly_Support_Activity.sql)
- **Key Metrics:**
    - Total Support Tickets
    - High-Severity Tickets
    - Urgent Tickets
    - Ticket Priority Distribution (%)
- **Status:** In Progress
