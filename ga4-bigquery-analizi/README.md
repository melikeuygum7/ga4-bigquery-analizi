# Google Analytics 4 (GA4) Data Analysis with BigQuery

## Project Overview

This project focuses on preparing, transforming, and analyzing Google Analytics 4 (GA4) event data using Google BigQuery.

The main objective is to create structured datasets for Business Intelligence (BI) reporting, analyze user sessions and conversion performance, and compare landing page effectiveness.

The project consists of three main tasks covering data preparation, traffic channel conversion analysis, and landing page performance evaluation.

## Tools & Technologies

- **Data Warehouse:** Google BigQuery
- **Analytics Platform:** Google Analytics 4 (GA4)
- **Query Language:** SQL
- **Data Source:** GA4 Public Dataset

## Project Tasks

### Data Preparation for BI Reports

**Objective:** Prepare a structured dataset from GA4 event data for Business Intelligence reporting.

Create a table containing the following fields:

- `event_timestamp`
- `user_pseudo_id`
- `session_id`
- `event_name`
- `country`
- `device_category`
- `source`
- `medium`
- `campaign`

**Requirements:**

- Include only events recorded in 2021.
- Filter the following event types:
  - `session_start`
  - `view_item`
  - `add_to_cart`
  - `begin_checkout`
  - `add_shipping_info`
  - `add_payment_info`
  - `purchase`
- Convert `event_timestamp` into the appropriate date/time format.

**Expected Outcome:** A clean and structured dataset ready for further BI analysis.

### Conversion Analysis by Traffic Channel and Date

**Objective:** Calculate conversion metrics by traffic source, medium, campaign, and date.

Create a conversion table containing:

- `event_date`
- `source`
- `medium`
- `campaign`
- `user_sessions_count`
- `visit_to_cart`
- `visit_to_checkout`
- `visit_to_purchase`

**Requirements:**

- Convert `event_timestamp` into `event_date`.
- Identify sessions using the combination of `user_id` and `session_id`.
- Include only sessions containing a `session_start` event.
- Calculate session-based conversion metrics.
- Group the results by `event_date`, `source`, `medium`, and `campaign`.

**Important Note:** Different users may share the same `session_id`. Therefore, both user identification and session identification must be considered to avoid incorrect session counts.

**Expected Outcome:** A conversion dataset that enables performance comparisons across traffic channels and marketing campaigns.

### Landing Page Conversion Comparison

**Objective:** Evaluate landing page performance using GA4 event data from 2020.

Extract the page path from event parameters and calculate the following metrics for each landing page:

- Unique user sessions
- Number of purchases
- Purchase conversion rate

**Requirements:**

- Extract the landing page path from GA4 event parameters.
- Use only data from 2020.
- Calculate unique sessions.
- Count purchase events.
- Calculate the purchase conversion rate for each landing page.

**Expected Outcome:** A landing page performance analysis that identifies which entry pages generate the highest purchase conversion rates.

## Key SQL Concepts & Techniques

The project applies the following SQL techniques:

- Common Table Expressions (CTEs)
- Nested and Repeated Fields
- `UNNEST()` for extracting event parameters
- `CASE WHEN` conditional logic
- `COUNT(DISTINCT ...)`
- `COUNTIF()`
- `SAFE_DIVIDE()`
- Timestamp and Date Functions
- Session Identification
- Data Filtering and Aggregation
- Conversion Rate Calculations
- `GROUP BY` and `ORDER BY`

## Project Objectives

- Prepare GA4 event data for BI reporting.
- Transform raw event timestamps into usable date and time fields.
- Identify unique user sessions accurately.
- Analyze user behavior throughout the e-commerce conversion funnel.
- Measure conversion performance across traffic channels.
- Compare landing page effectiveness based on purchase behavior.

## Expected Outcome

This project demonstrates practical skills in Google BigQuery and SQL, including event-level data transformation, session-based analysis, e-commerce funnel measurement, and conversion rate calculations.

The resulting datasets can be used as a foundation for Business Intelligence dashboards and data-driven marketing decisions.
