import pandas as pd
from pathlib import Path

# ---------------------------------------------------------
# Partner Operations Data Pipeline
# ---------------------------------------------------------

BASE_DIR = Path(__file__).resolve().parent.parent
DATA_DIR = BASE_DIR / "data"
OUTPUT_DIR = BASE_DIR / "output"

OUTPUT_DIR.mkdir(exist_ok=True)


# ---------------------------------------------------------
# 1. Load data
# ---------------------------------------------------------

partners = pd.read_csv(DATA_DIR / "partners.csv")
deals = pd.read_csv(DATA_DIR / "deals.csv")
activities = pd.read_csv(DATA_DIR / "activities.csv")


# ---------------------------------------------------------
# 2. Clean data
# ---------------------------------------------------------

partners["onboarding_date"] = pd.to_datetime(
    partners["onboarding_date"]
)

deals["deal_date"] = pd.to_datetime(
    deals["deal_date"]
)

activities["activity_date"] = pd.to_datetime(
    activities["activity_date"]
)

# Remove duplicate records
partners = partners.drop_duplicates(subset=["partner_id"])
deals = deals.drop_duplicates(subset=["deal_id"])
activities = activities.drop_duplicates(
    subset=["activity_id"]
)


# ---------------------------------------------------------
# 3. Calculate commercial metrics
# ---------------------------------------------------------

deal_metrics = deals.groupby("partner_id").agg(

    total_deals=("deal_id", "count"),

    pipeline_value=(
        "deal_value",
        lambda x: x[
            deals.loc[x.index, "deal_stage"]
            .isin(["Proposal", "Negotiation"])
        ].sum()
    ),

    closed_won_revenue=(
        "deal_value",
        lambda x: x[
            deals.loc[x.index, "deal_stage"]
            == "Closed Won"
        ].sum()
    ),

    partner_sourced_revenue=(
        "deal_value",
        lambda x: x[
            (
                deals.loc[x.index, "source"]
                == "Partner Sourced"
            )
            &
            (
                deals.loc[x.index, "deal_stage"]
                == "Closed Won"
            )
        ].sum()
    ),

    partner_influenced_revenue=(
        "deal_value",
        lambda x: x[
            (
                deals.loc[x.index, "source"]
                == "Partner Influenced"
            )
            &
            (
                deals.loc[x.index, "deal_stage"]
                == "Closed Won"
            )
        ].sum()
    )

).reset_index()


# ---------------------------------------------------------
# 4. Calculate activity metrics
# ---------------------------------------------------------

activity_metrics = activities.groupby(
    "partner_id"
).agg(

    total_activities=(
        "activity_id",
        "count"
    ),

    last_activity_date=(
        "activity_date",
        "max"
    )

).reset_index()


# ---------------------------------------------------------
# 5. Combine partner data
# ---------------------------------------------------------

partner_dashboard = partners.merge(
    deal_metrics,
    on="partner_id",
    how="left"
)

partner_dashboard = partner_dashboard.merge(
    activity_metrics,
    on="partner_id",
    how="left"
)


# ---------------------------------------------------------
# 6. Handle missing values
# ---------------------------------------------------------

numeric_columns = [
    "total_deals",
    "pipeline_value",
    "closed_won_revenue",
    "partner_sourced_revenue",
    "partner_influenced_revenue",
    "total_activities"
]

partner_dashboard[numeric_columns] = (
    partner_dashboard[numeric_columns]
    .fillna(0)
)


# ---------------------------------------------------------
# 7. Calculate partner health score
# ---------------------------------------------------------

def calculate_health_score(row):

    revenue_score = (
        30 if row["closed_won_revenue"] >= 150000
        else 20 if row["closed_won_revenue"] >= 75000
        else 10 if row["closed_won_revenue"] > 0
        else 0
    )

    pipeline_score = (
        25 if row["pipeline_value"] >= 150000
        else 15 if row["pipeline_value"] >= 75000
        else 10 if row["pipeline_value"] > 0
        else 0
    )

    activity_score = (
        25 if row["total_activities"] >= 3
        else 15 if row["total_activities"] >= 2
        else 10 if row["total_activities"] == 1
        else 0
    )

    status_score = (
        20 if row["status"] == "Active"
        else 0
    )

    return (
        revenue_score
        + pipeline_score
        + activity_score
        + status_score
    )


partner_dashboard["health_score"] = (
    partner_dashboard.apply(
        calculate_health_score,
        axis=1
    )
)


# ---------------------------------------------------------
# 8. Create health category
# ---------------------------------------------------------

def health_category(score):

    if score >= 80:
        return "Healthy"

    elif score >= 60:
        return "Needs Attention"

    return "At Risk"


partner_dashboard["health_category"] = (
    partner_dashboard["health_score"]
    .apply(health_category)
)


# ---------------------------------------------------------
# 9. Export dashboard dataset
# ---------------------------------------------------------

output_file = (
    OUTPUT_DIR
    / "partner_dashboard.csv"
)

partner_dashboard.to_csv(
    output_file,
    index=False
)

print(
    f"Dashboard dataset created: {output_file}"
)
