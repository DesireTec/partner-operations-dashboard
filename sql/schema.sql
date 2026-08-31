-- Partner Operations Dashboard
-- Database schema for partner, deal, and activity data

CREATE TABLE partners (
    partner_id VARCHAR(10) PRIMARY KEY,
    partner_name VARCHAR(100) NOT NULL,
    partner_type VARCHAR(50) NOT NULL,
    region VARCHAR(50) NOT NULL,
    tier VARCHAR(30) NOT NULL,
    status VARCHAR(20) NOT NULL,
    onboarding_date DATE NOT NULL
);

CREATE TABLE deals (
    deal_id VARCHAR(10) PRIMARY KEY,
    partner_id VARCHAR(10) NOT NULL,
    deal_name VARCHAR(150) NOT NULL,
    deal_stage VARCHAR(30) NOT NULL,
    deal_value DECIMAL(15,2) NOT NULL,
    deal_date DATE NOT NULL,
    source VARCHAR(30) NOT NULL,

    CONSTRAINT fk_deals_partner
        FOREIGN KEY (partner_id)
        REFERENCES partners(partner_id)
);

CREATE TABLE activities (
    activity_id VARCHAR(10) PRIMARY KEY,
    partner_id VARCHAR(10) NOT NULL,
    activity_type VARCHAR(50) NOT NULL,
    activity_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL,
    owner VARCHAR(100) NOT NULL,

    CONSTRAINT fk_activities_partner
        FOREIGN KEY (partner_id)
        REFERENCES partners(partner_id)
);
