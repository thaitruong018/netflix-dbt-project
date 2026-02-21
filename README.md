# 🎬 Netflix Analytics Project (dbt + Snowflake)

## 📌 Project Overview

This project is an end-to-end analytics engineering project built using:

- dbt (data transformation)
- Snowflake (data warehouse)
- SQL
- Snapshot & incremental models
- Data testing

The goal is to transform raw Netflix movie rating data into analytics-ready fact and dimension tables.

---

## 🏗️ Architecture

Raw Data → Staging → Intermediate → Fact Tables

- Raw: source data (movies, ratings, tags)
- Staging: cleaned and standardized data
- Fact: analytical tables for reporting

---

## 📂 Project Structure

models/
  staging/
  fct/
snapshots/
tests/
macros/

---

## ⚙️ Key Features

- Incremental models
- Snapshot strategy (timestamp)
- Surrogate key generation
- Custom generic tests
- dbt built-in tests
- Source freshness checks

---

## 🧪 Example Model (Incremental)

```sql
{{ config(materialized='incremental') }}

select *
from {{ ref('src_ratings') }}

{% if is_incremental() %}
where rating_timestamp >
      (select max(rating_timestamp) from {{ this }})
{% endif %}
