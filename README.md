<img width="589" height="327" alt="Dashboard-Image" src="https://github.com/user-attachments/assets/dcbda6ec-e9de-4022-8dba-18464fe6354b" />

# Banking Credit Risk & Default Analytics

**Tools:** PostgreSQL | SQL | Power BI | DAX  
**Domain:** Banking | Credit Risk | Customer Analytics

## Project Overview

This project analyzes credit card customer data to understand default payment behaviour and identify customer segments associated with credit risk.

Using PostgreSQL, the dataset was imported, cleaned, validated, and analyzed through SQL queries. An interactive Power BI dashboard was developed to present key performance indicators and customer default patterns.

## Business Objectives

- Measure the overall credit card default rate.
- Understand default patterns across customer age groups.
- Compare default behaviour by gender.
- Analyze customer repayment and billing behaviour.
- Present key findings through an interactive Power BI dashboard.

## Dataset

- Dataset: Taiwan Credit Card Default Dataset
- Records: 30,000 customer records
- Domain: Credit Card Default Prediction
- Target variable: `default_payment_next_month`

The target variable indicates whether a customer defaulted on payment in the following month.

## Tools & Technologies

| Tool | Purpose |
|---|---|
| PostgreSQL | Data storage, cleaning and validation |
| SQL | Business analysis and KPI calculations |
| Power BI | Interactive dashboard and visualization |
| DAX | Dashboard measures and calculations |

## Project Workflow

### 1. Data Import & Validation
- Imported the dataset into PostgreSQL.
- Checked record counts and customer identifiers.
- Identified duplicate records.
- Validated the cleaned dataset.

### 2. SQL Analysis
- Calculated total customers and defaulted customers.
- Calculated the overall default rate.
- Analyzed default counts across age groups.
- Compared defaulted customers by gender.
- Prepared additional queries for education, marital status, repayment and billing analysis.

### 3. Power BI Dashboard
Created an interactive dashboard containing:
- Total Customers
- Total Defaulted Customers
- Default Rate
- Average Customer Age
- Average Credit Limit
- Age-wise default analysis
- Gender-wise default analysis
- Monthly payment and bill amount trends
- Customer segmentation filters

## Key Validated Findings

| Metric | Result |
|---|---:|
| Total Customers | 30,000 |
| Defaulted Customers | 6,636 |
| Overall Default Rate | 22.12% |
| Average Customer Age | 35.49 |
| Average Credit Limit | 167.48K |

### Gender-wise Defaulted Customers

| Gender | Defaulted Customers |
|---|---:|
| Male | 2,873 |
| Female | 3,763 |

### Age-wise Defaulted Customers

| Age Group | Defaulted Customers |
|---|---:|
| 21–30 | 2,471 |
| 31–40 | 2,189 |
| 41–50 | 1,399 |
| 51–60 | 504 |
| Above 60 | 73 |

The overall customer count, default count, default rate, age-group counts and gender counts were validated against PostgreSQL results.

## Repository Structure

- `sql/` — SQL scripts for data validation and business analysis.
- `powerbi/` — Power BI dashboard and screenshot.
- `data/` — Dataset information and source instructions.
- `documentation/` — Project methodology, data dictionary and business findings.

## How to Explore the Project

1. Download the dataset from its original source.
2. Import the dataset into PostgreSQL.
3. Execute the SQL scripts in the documented order.
4. Open the Power BI dashboard file.
5. Connect to the cleaned dataset or update the data source settings as required.

## Project Status

The PostgreSQL data validation, core KPI analysis, age and gender analysis, and Power BI dashboard have been completed and validated.

Additional business analysis and final documentation are being finalized.

## Author

**Jayesh Mahajan**  
Data Analytics | SQL | PostgreSQL | Power BI

