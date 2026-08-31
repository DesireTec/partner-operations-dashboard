# Partner Operations Dashboard — Specification

## Purpose

Provide Partnerships leadership with a centralized view of partner performance, commercial contribution, engagement, and operational health.

The dashboard is designed to support three decisions:

1. Which partners are performing?
2. Which partners need intervention?
3. Where should Partnerships invest resources?

---

## Dashboard Pages

### 1. Executive Overview

Key metrics:

* Total Partners
* Active Partners
* Partner-Sourced Revenue
* Partner-Influenced Revenue
* Open Pipeline
* Total Deals
* Average Partner Health Score

Visuals:

* Revenue by Partner
* Pipeline by Partner
* Revenue by Partner Type
* Partner Health Distribution
* Monthly Deal Trend

---

### 2. Partner Performance

Metrics:

* Revenue
* Pipeline
* Closed Won Deals
* Total Deals
* Win Rate
* Partner-Sourced Revenue
* Partner-Influenced Revenue

Filters:

* Partner
* Partner Type
* Region
* Tier
* Status

---

### 3. Partner Health

Health score components:

* Revenue contribution
* Pipeline contribution
* Partner activity
* Active/inactive status

Health categories:

* Healthy: 80–100
* Needs Attention: 60–79
* At Risk: 0–59

The page should highlight partners requiring intervention.

---

### 4. Partner Attribution

Track:

* Partner-Sourced Revenue
* Partner-Influenced Revenue
* Pipeline Contribution
* Revenue Contribution by Partner
* Attribution by Partner Type

---

## Business Questions

The dashboard should help answer:

* Which partners generate the most revenue?
* Which partners generate the most pipeline?
* Which partner types perform best?
* Which regions have the strongest partner contribution?
* Which partners are becoming inactive?
* Which partners have high pipeline but low conversion?
* Which partners require additional enablement?
* Where should partnership resources be prioritized?

---

## Data Sources

* Partners master data
* Deal/opportunity data
* Partner activity data
* SQL analytical models

## Data Model

Partners → Deals
Partners → Activities

Primary relationship:

`partner_id`

---

## Expected Outcome

Create a single source of truth for partner performance and operational decision-making, reducing manual reporting and enabling leadership to identify growth opportunities and partner risks quickly.
