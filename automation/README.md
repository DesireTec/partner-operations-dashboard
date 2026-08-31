# Partner Data Pipeline

This pipeline transforms partner, deal, and activity data into a consolidated dataset for partnership performance reporting.

## What It Does

1. Loads partner, deal, and activity data.
2. Cleans and validates the datasets.
3. Calculates partner pipeline and revenue.
4. Calculates partner activity metrics.
5. Combines the datasets.
6. Calculates a Partner Health Score.
7. Classifies partners as Healthy, Needs Attention, or At Risk.
8. Exports a dashboard-ready CSV file.

## Run Locally

Install the required dependency:

```bash
pip install -r requirements.txt
```

Run the pipeline:

```bash
python automation/partner_pipeline.py
```

The generated dataset will be saved to:

```text
output/partner_dashboard.csv
```

## Data Privacy

All datasets included in this repository are synthetic and created for demonstration purposes. No confidential company, merchant, customer, or partner information is used.
