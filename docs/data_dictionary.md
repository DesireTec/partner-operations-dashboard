# Partner Operations Data Dictionary

## Purpose

This document defines the key data fields, metrics, and business logic used in the Partner Operations Dashboard.

## Partner Metrics

### Total Partners

Count of unique partner records.

### Active Partners

Count of partners where status = Active.

### Active Partner Rate

Active Partners / Total Partners.

## Commercial Metrics

### Pipeline Value

Total value of deals currently in Proposal or Negotiation stages.

### Closed-Won Revenue

Total value of deals where deal stage = Closed Won.

### Partner-Sourced Revenue

Closed-Won revenue from deals classified as Partner Sourced.

### Partner-Influenced Revenue

Closed-Won revenue from deals classified as Partner Influenced.

## Engagement Metrics

### Total Activities

Count of recorded partner activities.

### Last Activity Date

Most recent recorded activity date for each partner.

## Partner Health Score

The Partner Health Score combines commercial performance, pipeline strength, partner engagement, and active status.

Maximum score: 100.

### Revenue Component — 30 points

* 30 points: Closed-Won Revenue >= $150,000
* 20 points: Closed-Won Revenue >= $75,000
* 10 points: Closed-Won Revenue > $0
* 0 points: No closed-won revenue

### Pipeline Component — 25 points

* 25 points: Pipeline >= $150,000
* 15 points: Pipeline >= $75,000
* 10 points: Pipeline > $0
* 0 points: No pipeline

### Activity Component — 25 points

* 25 points: 3+ activities
* 15 points: 2 activities
* 10 points: 1 activity
* 0 points: No activity

### Status Component — 20 points

* 20 points: Active
* 0 points: Inactive

## Health Categories

### Healthy

Score >= 80

### Needs Attention

Score >= 60 and < 80

### At Risk

Score < 60

## Operational Use

The health score is intended to support partner prioritization and operational decision-making.

Partners classified as At Risk should be reviewed for:

* Low engagement
* Weak pipeline
* Low or zero revenue
* Inactive status
* Need for partner enablement or account intervention

The score is a decision-support indicator and should be combined with qualitative partner context before major commercial decisions are made.

## Data Privacy

All data in this project is synthetic and intended solely for demonstration and portfolio purposes.
