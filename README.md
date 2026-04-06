# SaaS Analytics dbt Project

A dbt project for SaaS business analytics. Transforms raw subscription, customer, and invoice data into actionable revenue and product metrics.

**Stack:** dbt, BigQuery, SQL

---

## 📊 Project Overview

This project demonstrates end-to-end data engineering practices:

- **Data Ingestion:** CSV seeds loaded into BigQuery
- **Staging Layer:** Raw data cleaned and validated (3 staging models)
- **Transformation:** Business logic applied (2 intermediate models)
- **Analytics:** Ready-to-query mart tables (3 mart models)
- **Quality:** 18 data quality tests ensuring reliability
- **Documentation:** Auto-generated with dbt docs

**Key Metrics Generated:**
- Monthly Recurring Revenue (MRR)
- Customer Churn Rate
- Average Revenue Per User (ARPU)
- Customer Lifetime Value (LTV)
- Plan Performance Analysis

---

## 🏗️ Project Structure

```
saas_analytics/
├── models/
│   ├── staging/              # Raw data cleanup
│   │   ├── sources.yml       # Data source definitions
│   │   ├── stg_customers.sql
│   │   ├── stg_subscriptions.sql
│   │   ├── stg_invoices.sql
│   │   └── schema.yml        # Staging tests
│   │
│   ├── intermediate/         # Business logic transformation
│   │   ├── int_subscriptions_enriched.sql
│   │   └── int_monthly_metrics.sql
│   │
│   └── marts/                # Analytics-ready tables
│       ├── finance/
│       │   ├── fct_monthly_revenue.sql
│       │   └── dim_customer_ltv.sql
│       │
│       ├── product/
│       │   └── fct_plan_analysis.sql
│       │
│       └── schema.yml        # Mart documentation
│
├── tests/                    # Custom data quality tests
├── macros/                   # Reusable SQL functions
├── data/                     # Seed data (CSVs)
│   ├── customers.csv
│   ├── subscriptions.csv
│   └── invoices.csv
│
├── dbt_project.yml           # dbt configuration
├── profiles.yml              # BigQuery connection
└── README.md
```


---

## 🚀 Getting Started

### Prerequisites
- Python 3.10+
- BigQuery project with billing enabled
- Service account JSON key

### Installation

1. **Clone the repository:**
```bash
   git clone <repo-url>
   cd saas-analytics-dbt
```

2. **Create virtual environment:**
```bash
   python3 -m venv venv
   source venv/bin/activate
```

3. **Install dbt:**
```bash
   pip install dbt-core dbt-bigquery
```

4. **Configure BigQuery connection:**
```bash
   mkdir -p ~/.dbt
   nano ~/.dbt/profiles.yml
```

   Add:
```yaml
   saas_analytics:
     outputs:
       dev:
         type: bigquery
         project: YOUR_GCP_PROJECT_ID
         dataset: saas_analytics_dev
         threads: 4
         timeout_seconds: 300
         location: US
         keyfile: /path/to/service-account-key.json
     target: dev
```

5. **Test connection:**
```bash
   dbt debug
```

---

## 📚 Running dbt Commands

### Load seed data
```bash
dbt seed
```
Loads CSV files into BigQuery as raw tables.

### Run transformations
```bash
dbt run
```
Executes all models (staging → intermediate → marts).

### Run data quality tests
```bash
dbt test
```
Runs 18 tests including:
- Uniqueness checks
- Not-null validations
- Referential integrity
- Accepted value ranges

### Generate documentation
```bash
dbt docs generate
dbt docs serve
```
Creates interactive documentation at `http://localhost:8000`

### Full refresh
```bash
dbt run --full-refresh
```
Rebuilds all tables from scratch.

---

## 📊 Key Models

### Finance Mart

**`fct_monthly_revenue`** - Monthly revenue metrics
- MRR (Monthly Recurring Revenue)
- ARPU (Average Revenue Per User)
- Churn Rate %
- Month-over-Month Growth %

**`dim_customer_ltv`** - Customer value analysis
- Estimated Lifetime Value
- Plan mix (Starter/Pro/Enterprise)
- Customer segments (High/Mid/Low Value)

### Product Mart

**`fct_plan_analysis`** - Plan performance
- Subscription counts by plan
- Revenue by plan
- Average tenure
- Active vs churned distribution

---

## 🧪 Data Quality

18 tests ensure data reliability:

| Test | Count |
|------|-------|
| Uniqueness | 3 |
| Not Null | 9 |
| Referential Integrity | 2 |
| Accepted Values | 2 |
| Type Validation | 2 |

Example:
```yaml
tests:
  - unique        # No duplicate customer IDs
  - not_null      # All subscriptions have amounts
  - relationships # All customer IDs exist
  - accepted_values: ['Starter', 'Pro', 'Enterprise']
```

---

## 💡 Key Skills Demonstrated

✅ **dbt Best Practices**
- Staging → Intermediate → Marts layering
- Source definitions with data lineage
- Modular model architecture

✅ **SQL Expertise**
- Window functions (LAG for growth calculations)
- Aggregations and grouping
- Date/time manipulation
- Null handling

✅ **Data Quality**
- Comprehensive testing strategy
- Unique key enforcement
- Referential integrity checks

✅ **Documentation**
- Schema documentation
- Column-level descriptions
- Auto-generated lineage diagrams

✅ **Cloud Data Warehouse**
- BigQuery project setup
- Dataset organization
- Query optimization

---

## 📈 Sample Outputs

### Monthly Revenue Trend
```
month_date    | mrr      | arpu   | churn_rate | mrr_growth
2023-01-01    | $2,695   | $449   | 0%         | NULL
2023-02-01    | $2,496   | $416   | 33.33%     | -7.38%
2023-03-01    | $2,894   | $384   | 0%         | 15.94%
```

### Customer LTV Segments
```
customer_segment | count | avg_ltv
High Value       | 3     | $8,450
Mid Value        | 4     | $1,750
Low Value        | 3     | $495
```
---

## 🔄 Data Refresh Schedule

Currently manual. To automate:
1. Deploy to dbt Cloud
2. Set schedule (e.g., daily at 6 AM)
3. Enable CI/CD on PRs

---

## 🛠️ Technologies Used

- **dbt:** Data transformation and orchestration
- **BigQuery:** Cloud data warehouse
- **SQL:** Data transformation logic
- **Python:** Environment management
- **Git:** Version control

---

## 📖 Documentation

Full documentation available after running:
```bash
dbt docs generate
dbt docs serve
```

Includes:
- Data lineage diagram
- Table schemas
- Column descriptions
- Test results
- Model dependencies

---

## 🚀 Next Steps / Future Enhancements

- [ ] Deploy to dbt Cloud for scheduled runs
- [ ] Add dbt tests for marts layer
- [ ] Implement incremental models (dbt requires billing)
- [ ] Create Looker/Tableau dashboard connected to marts
- [ ] Add snapshot models for slowly changing dimensions
- [ ] Set up CI/CD pipeline for PR validation

---

## 💬 Questions?

This project demonstrates core analytics engineering skills:
- Data modeling and transformation
- SQL proficiency
- Testing and data quality
- dbt framework expertise
- Cloud data warehouse knowledge

**Happy analyzing!** 📊
