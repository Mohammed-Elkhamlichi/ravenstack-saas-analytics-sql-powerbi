# Change Over Time Analysis

## Objective

_Analyze the month-over-month evolution of RavenStack's key SaaS business metrics to identify growth trends, performance fluctuations, and potential business risks. Evaluate customer acquisition, recurring revenue (MRR and ARR), subscription activity, customer churn, product engagement, and customer support activity to understand business performance over time, detect emerging patterns, and generate actionable insights that support data-driven decisions._

## Analysis Scope & Business Questions

### 1. Monthly Subscription Acquisition

- **Business Question:** How many new subscriptions and accounts does RavenStack acquire each month, how much new MRR do they generate, and how does acquisition evolve over time?
- **SQL File:** [Monthly Subscription Acquisition](./01_Monthly_Subscription_acquisition.sql)

- **Key Metrics:**
    - New Subscriptions
    - New Accounts
    - New MRR
    - Month-over-Month Growth (%)
- **Status:** Completed

  | ticket_id | priority | submitted_date | status |
  | --- | --- | --- | --- |
  | TKT-1042 | urgent | 2026-10-04 | open |
  | TKT-1043 | high | 2026-10-05 | resolved |
  | TKT-1044 | medium | 2026-10-06 | in_progress |
- **Key Findings**
    - **Trend:** Describe how new subscriptions evolve over time.
    - **Highest Month:** Identify the month with the highest acquisition.
    - **Observation:** Explain any significant increases or decreases.

- **Business Implications**

### 2. Monthly Active Recurring Revenue

- **Business Question:** How do active accounts, Monthly Recurring Revenue (MRR), and Annual Recurring Revenue (ARR) evolve month over month?
- **SQL File:** [Monthly Active MRR & ARR](./02_Monthly_Active_MRR_ARR.sql)
- **Key Metrics:**
    - Active Accounts
    - Active Subscriptions
    - Active MRR
    - Active ARR
- **Status:** Completed

### 3. Subscription Plan & Billing Mix

- **Business Question:** How does the distribution of new subscriptions and recurring revenue change across subscription plans (Basic, Pro, Enterprise) and billing frequencies (Monthly vs. Annual)?
- **SQL File:** [Subscription Plan & Billing Mix](./03_Monthly_Plan_Billing_Mix.sql)
- **Key Metrics:**
    - New Subscriptions by Plan
    - New MRR by Plan
    - Subscription Mix (%)
    - Billing Frequency Distribution
- **Status:** Completed

### 4. Monthly Subscription Cancellations & Lost Revenue

- **Business Question:** How many subscriptions are cancelled each month, how many accounts experience cancellations, and how much recurring revenue is lost?
- **SQL File:** [Monthly Subscription Cancellations & Lost Revenue](./04_Monthly_Cancellations_Lost_Revenue.sql)
- **Key Metrics:**
    - Cancelled Subscriptions
    - Accounts With Cancellations
    - Lost MRR
    - Lost ARR
    - Month-over-Month Change in Lost MRR (%)
- **Status:** Completed

### 5. Monthly Account Signups & Seat Footprint

- **Business Question:** How do new account registrations and their initial seat allocations evolve over time?
- **SQL File:** [Monthly Account Signups & Seat Footprint](./05_Monthly_Account_Seat_Footprint.sql)
- **Key Metrics:**
    - New Account Signups
    - Total Initial Seats
    - Average Initial Seats per Account
- **Status:** Completed

### 6. Monthly Product Feature Usage

- **Business Question:** How does product usage evolve over time, and which features generate the highest engagement across active subscriptions?
- **SQL File:** [Monthly Product Feature Usage](./06_Monthly_Feature_Usage.sql)
- **Key Metrics:**
    - Total Feature Usage
    - Active Subscriptions Using Features
    - Usage by Feature
    - Average Usage Per Subscription
- **Status:** Completed

### 7. Monthly Customer Support Activity

- **Business Question:** How does customer support demand evolve over time, particularly regarding total ticket volume and high-severity issues?
- **SQL File:** [Monthly Customer Support Activity](./07_Monthly_Support_Activity.sql)
- **Key Metrics:**
    - Total Support Tickets
    - High-Severity Tickets
    - Urgent Tickets
    - Ticket Priority Distribution (%)
- **Status:** Completed

---

## Analysis Methodology

Each business question will follow the same analytical process:

1. **Business Understanding:** Define the business question and analytical objective.
2. **Data Investigation:** Identify relevant tables, columns, date fields, and relationships.
3. **Metric Definition:** Establish clear metric definitions and calculation logic.
4. **SQL Development:** Write queries to extract, aggregate, and analyze the required data.
5. **Validation:** Check results, data consistency, and calculation accuracy.
6. **Trend Analysis:** Examine month-over-month changes and identify significant patterns.
7. **Business Interpretation:** Translate findings into meaningful business insights.

```txt
Key Finding: What happened?

Business Implication: Why does it matter?

Recommendation: What should the business do?
```

## Key Findings

### 1. Monthly Subscription Acquisition

- **Trend:** Describe how new subscriptions evolve over time.
- **Highest Month:** Identify the month with the highest acquisition.
- **Observation:** Explain any significant increases or decreases.

### 2. Monthly Active Recurring Revenue

- **Trend:** Describe how Active MRR and ARR evolve.
- **Observation:** Identify significant revenue changes.

### 3. Subscription Plan & Billing Mix

- **Popular Plan:** Identify the plan attracting the most subscriptions.
- **Billing Preference:** Compare monthly and annual billing.
- **Observation:** Highlight changes in subscription mix.

### 4. Monthly Subscription Cancellations & Lost Revenue

- **Trend:** Describe cancellation and lost revenue patterns.
- **Observation:** Identify months with unusually high lost MRR.

### 5. Monthly Account Signups & Seat Footprint

- **Trend:** Describe account registration growth.
- **Observation:** Explain changes in initial seat allocation.

### 6. Monthly Product Feature Usage

- **Trend:** Describe product usage over time.
- **Popular Features:** Identify the most frequently used features.
- **Observation:** Highlight changes in feature usage.

### 7. Monthly Customer Support Activity

- **Trend:** Describe support ticket volume.
- **Priority:** Identify changes in urgent and high-priority tickets.
- **Observation:** Highlight unusual support demand.

---

## Business Implications

### 1. Customer Acquisition

Explain what acquisition trends suggest about RavenStack's growth.

### 2. Revenue Performance

Explain what MRR, ARR, and lost revenue trends suggest about financial performance.

### 3. Subscription Performance

Discuss plan preferences, billing patterns, and cancellation risks.

### 4. Product Engagement

Explain what feature usage suggests about customer engagement.

### 5. Customer Support

Discuss what ticket volume and priority distribution suggest about customer support demand.

---

## Recommendations

Document actionable recommendations based on the findings.

## Overall Business Insights

Summarize the most important findings across all seven analyses.

## Overall Recommendations

Present the main actions RavenStack should consider based on the combined findings.
