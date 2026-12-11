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

    - [Download Power BI Report](./Power_BI/RavenStack_Change_Over_Time_Analysis.pbix)

- **Key Findings:**
    - RavenStack recorded **5,000** new subscriptions and **2,935** monthly active subscribing accounts from Jan 2023 to Dec 2024 _(across **500** unique accounts, as individual accounts can add new subscriptions across multiple months)_.
    - Total New MRR generated across the 24-month period reached **$11.34M**.
    - Monthly subscription acquisition followed a strong upward trend, growing from **3** subscriptions in Jan 2023 to **953** in Dec 2024.
    - Monthly New MRR scaled considerably over time, reaching **$2.27M** in Dec 2024.
    - Subscription acquisition ended the period with a latest month-over-month growth rate of **55.72%** (following early volatility in 2023).
- **Business Implications:**
    - Accelerating acquisition (from **3** to **953** monthly subscriptions) validates strong product-market fit, though heavy late-period volume means onboarding and customer success capacity must scale in parallel to prevent early churn.
- **Status:** _Completed_

### 2. Monthly Active Recurring Revenue

- **Business Question:** How do active accounts, Monthly Recurring Revenue (MRR), and Annual Recurring Revenue (ARR) evolve month over month?
- **SQL Analysis:** [View SQL Query](./sql/02_Monthly_Active_MRR_ARR.sql)
- **SQL View:** `reporting.vw_monthly_active_mrr_arr`

- **Key Metrics:**
    - Active Accounts
    - Active Subscriptions
    - Active MRR
    - Active ARR
- **Power BI Dashboard**
    - ![View Dashboard Screenshot](./Images/02_Monthly_Active_MRR_ARR.png)

    - [Download Power BI Report](./Power_BI/RavenStack_Change_Over_Time_Analysis.pbix)

- **Key Findings:**
    - RavenStack recorded **500** active accounts and **4,514** active subscriptions from Jan 2023 to Dec 2024.
    - Total Active MRR generated reached **$10.16M** in Dec 2024.
    - Total Active ARR generated reached **$121.92M** in Dec 2024.
- **Business Implications:**
    - Reaching **$10.16M** in Active MRR (**$121.92M**ARR) demonstrates strong compounding revenue scale; leadership should monitor net expansion alongside new logos to sustain growth momentum.
- **Status:** _Completed_

### 3. Subscription Plan & Billing Mix

- **Business Question:** How does the distribution of new subscriptions and recurring revenue change across subscription plans (Basic, Pro, Enterprise) and billing frequencies (Monthly vs. Annual)?
- **SQL Analysis:** [View SQL Query](./sql/03_Monthly_Plan_Billing_Mix.sql)
- **SQL View:** `reporting.vw_monthly_plan_billing_mix`

- **Key Metrics:**
    - New Subscriptions by Plan
    - New MRR by Plan
    - Subscription Mix (%)
    - Billing Frequency Distribution
- **Power BI Dashboard**
    - ![View Dashboard Screenshot](./Images/03_Monthly_Plan_Billing_Mix.png)

    - [Download Power BI Report](./Power_BI/RavenStack_Change_Over_Time_Analysis.pbix)

- **Key Findings:**
    - RavenStack recorded **5,000** new subscriptions from Jan 2023 to Dec 2024:
        - **Annual** billing accounts for **50.78%** of total new subscriptions.
        - **Monthly** billing accounts for **49.22%** of total new subscriptions.
    - Total New ARR generated across the 24-month period reached **$136.06M**.
    - Total New MRR generated across the 24-month period reached **$11.34M**:
        - **Enterprise** plan accounts for **74.73% ($8.47M)** of total new MRR
        - **Pro** plan accounts for **18.57% ($2.11M)** of total new MRR
        - **Basic** plan accounts for **6.71% ($0.76M)** of total new MRR
- **Business Implications:**
    - With Enterprise generating **74.73% ($8.47M)** of New MRR and Annual contracts representing **50.78%** of subscriptions, upmarket sales and multi-year/annual billing incentives are the primary drivers of predictable cash flow.
- **Status:** _Completed_

### 4. Monthly Subscription Cancellations & Lost Revenue

- **Business Question:** How many subscriptions are cancelled each month, how many accounts experience cancellations, and how much recurring revenue is lost?
- **SQL Analysis:** [View SQL Query](./sql/04_Monthly_Cancellations_Lost_Revenue.sql)
- **SQL View:** `reporting.vw_monthly_cancellations_lost_revenue`

- **Key Metrics:**
    - Cancelled Subscriptions
    - Accounts With Cancellations
    - Lost MRR
    - Lost ARR
    - Month-over-Month Change in Lost MRR (%)
- **Power BI Dashboard**
    - ![View Dashboard Screenshot](./Images/04_Monthly_Cancellations_Lost_Revenue.png)

    - [Download Power BI Report](./Power_BI/RavenStack_Change_Over_Time_Analysis.pbix)

- **Key Findings:**
    - RavenStack recorded **486** cancelled subscriptions and **427** monthly account cancellation instances _(counted per month, so an account cancelling across multiple months is counted once per month)_ from Jan 2023 to Dec 2024 (**9.72%** overall subscription cancellation rate out of **5,000** new subscriptions).
    - Cumulative **Lost MRR** across the 24-month period reached **$1.18M**, with cancellations surging in **Dec 2024** to **193** subscriptions (**39.71%** of total cancellations) and **$574.64K** in Monthly Lost MRR (**48.73%** of total Lost MRR).
    - Cumulative **Lost ARR** across the 24-month period reached **$14.15M**.
    - In **Q4 2024**, Monthly Lost MRR accelerated every month—rising **+41%** in Oct (**$110.06K**), **+70%** in Nov (**$187.11K**), and **+207%** in Dec (**$574.64K**).
- **Business Implications:**
    - The sharp **Q4 2024** surge in cancellations (**193** in **Dec 2024**; **$574.64K** Lost MRR) signals an urgent retention risk—requiring cohort-level churn root-cause analysis and proactive renewal outreach for high-value accounts.
- **Status:** _Completed_

### 5. Monthly Account Signups & Seat Footprint

- **Business Question:** How do new account registrations and their initial seat allocations evolve over time?
- **SQL Analysis:** [View SQL Query](./sql/05_Monthly_Account_Seat_Footprint.sql)
- **SQL View:** `reporting.vw_monthly_account_seat_footprint`

- **Key Metrics:**
    - New Account Signups
    - Total Initial Seats
    - Average Initial Seats per Account
- **Power BI Dashboard**
    - ![View Dashboard Screenshot](./Images/05_Monthly_Account_Seat_Footprint.png)

    - [Download Power BI Report](./Power_BI/RavenStack_Change_Over_Time_Analysis.pbix)

- **Key Findings:**
    - RavenStack recorded **500** new account signups from Jan 2023 to Dec 2024, averaging **20.83** new signups per month.
    - Newly registered accounts brought in **10,280** total initial seats, averaging **20.56** initial seats per account.
    - Monthly new account signups reached a high of **32** in **Nov 2024** and a low of **13** (seen in **Jun 2023** and **Feb 2024**), while monthly initial seats peaked at **755** in **Oct 2024** and bottomed at **161** in **Apr 2023**.
    - Month-over-month signup growth showed high volatility between **-50%** and **+108%**, marked by major surges in **Mar 2024** (**+108%**, from 13 to 27 signups) and **May 2023** (**+73%**, from 15 to 26), alongside sharp contractions in **Jun 2023** (**-50%**) and **Dec 2024** (**-47%**, dropping from 32 to 17).

- **Business Implications:**
    - Stable average initial seat size (**20.56** seats/account) paired with volatile monthly signup counts (**-50%** to **+108%**) indicates that top-of-funnel lead consistency, rather than deal sizing, is the main lever for smoother growth.
- **Status:** _Completed_

### 6. Monthly Product Feature Usage

- **Business Question:** How do overall product usage volume, active subscription reach, and engagement intensity evolve month over month?
- **SQL Analysis:** [View SQL Query](./sql/06_Monthly_Feature_Usage.sql)
- **SQL View:** `reporting.vw_monthly_feature_usage`

- **Key Metrics:**
    - Total Feature Usage Events
    - Total Feature Usage seconds
    - Active Subscriptions
    - Active Features Used
    - Avg Events Per Active Subscription
    - MoM Usage Change (%)
- **Power BI Dashboard**
    - ![View Dashboard Screenshot](./Images/06_Monthly_Feature_Usage.png)

    - [Download Power BI Report](./Power_BI/RavenStack_Change_Over_Time_Analysis.pbix)

- **Key Findings:**
    - RavenStack recorded **250,325** total feature usage events across **40** distinct features from Jan 2023 to Dec 2024, averaging **10,430.21** events per month.
    - Monthly feature usage peaked at **11.43K** in **Oct 2024** and hit a low of **9.48K** in both **Feb 2023** and **Nov 2023**.
    - Average usage per active subscription reached a high of **11.55** in **Jul 2023** and a low of **10.84** in **Feb 2023**, averaging **11.09** overall.
    - Cumulative active subscription-month engagements totaled **22,564** across the 24-month period (reflecting subscriptions that can use multiple features within a month).
    - Month-over-month usage growth stayed balanced between **-13.45%** in **Nov 2023** and **+16.39%** in **Mar 2023**.
- **Business Implications:**
    - Consistent per-subscription engagement (**11.09** events/month across **40** features) shows steady baseline product utility, creating an opportunity to drive deeper feature adoption among lower-usage tiers before renewal windows.
- **Status:** _Completed_

### 7. Monthly Customer Support Activity

- **Business Question:** How do customer support ticket volume, severity distribution, resolution speed, escalations, and MoM ticket changes evolve month over month?
- **SQL Analysis:** [View SQL Query](./sql/07_Monthly_Support_Activity.sql)
- **SQL View:** `reporting.vw_monthly_support_activity`

- **Key Metrics:**
    - Total Support Tickets
    - Ticket Volume & Share (%) by Priority (Urgent, High, Medium, Low)
    - Escalated Tickets & Escalation Rate (%)
    - Average Resolution Time (Hours)
    - MoM Ticket Volume Change (%)

- **Power BI Dashboard**
    - ![View Dashboard Screenshot](./Images/07_Monthly_Support_Activity.png)

    - [Download Power BI Report](./Power_BI/RavenStack_Change_Over_Time_Analysis.pbix)

- **Key Findings:**
    - RavenStack recorded **2,000** total support tickets from **Jan 2023** to **Dec 2024**, with an average resolution time of **35.93 hours**.
    - Monthly support ticket volume reached a high of **98** in **Dec 2024** and a low of **59** in **Feb 2023**, averaging **83.33** tickets per month.
    - The monthly escalation rate reached a high of **8.64%** in **May 2024** and a low of **1.20%** in both **Jan 2023** and **Jul 2023**, averaging **4.77%** overall.
    - Month-over-month ticket volume fluctuated between **-28.92%** (Feb 2023) and **+45.76%** (Mar 2023), reflecting early volatility before stabilizing in 2024.
- **Business Implications:**
    - Maintaining a low **4.77%** escalation rate across **2,000** tickets confirms strong **Tier 1** support efficiency, though the **35.93-hour** average resolution time and **May 2024** escalation spike (**8.64%**) highlight areas to streamline SLA turnaround during peak load.
- **Status:** _Completed_
