# Walmart Weekly Sales Forecasting & Retail Analytics

![Dashboard](src/walmart-sales-forecasting-dashboard.png)

End-to-end analytics project analyzing **retail sales performance and demand drivers** using **Python, SQL, Machine Learning, and Power BI**.

This project simulates a real-world analytics workflow used by data analysts to understand retail demand patterns and forecast weekly sales.

---

# Business Problem

Retail companies need to understand what factors drive weekly sales fluctuations in order to improve inventory planning, promotion strategies, and store performance.

The goal of this project is to analyze historical Walmart sales data and identify:

* Key drivers of weekly sales
* Impact of promotions and holidays
* Differences in performance across stores and departments
* A predictive model capable of forecasting future sales

---

# Project Overview

This project analyzes the **Walmart Store Sales dataset** to identify retail demand patterns and forecast weekly sales using machine learning models.

The workflow includes:

* Data preparation and feature engineering using **Python**
* Model benchmarking across multiple machine learning algorithms
* Model explainability using **SHAP analysis**
* SQL queries for business insights
* Interactive dashboard development in **Power BI**

---

# Tools & Technologies

### Programming & Machine Learning

* Python
* Pandas
* NumPy
* Scikit-learn
* XGBoost
* LightGBM
* SHAP

### Data Analysis

* SQL

### Visualization

* Power BI

---

# Data Source

Dataset obtained from Kaggle:

`Walmart Recruiting: Store Sales Forecasting`

The dataset contains **weekly sales data for 45 Walmart stores across multiple departments from 2010–2012**.

---

# Dataset

The dataset consists of three primary tables:

| Table        | Description                                                                             |
| ------------ | --------------------------------------------------------------------------------------- |
| train.csv    | Weekly sales by store and department                                                    |
| features.csv | External variables including temperature, fuel price, CPI, unemployment, and promotions |
| stores.csv   | Store metadata including store type and size                                            |

After merging the datasets, the analytical dataset contains:

* Store
* Department
* Weekly Sales
* Date
* Holiday indicator
* Temperature
* Fuel price
* CPI
* Unemployment
* Promotional markdowns
* Store type
* Store size

---

# Feature Engineering

Several features were engineered to improve forecasting performance.

### Time Features

* Year
* Month
* Week number

### Lag Features

* Previous week sales
* 2-week lag
* 4-week lag

### Rolling Features

* 4-week rolling mean
* 4-week rolling standard deviation

These features help capture **seasonality, demand momentum, and short-term sales trends**.

---

# Model Comparison

Multiple regression models were evaluated using **Mean Absolute Error (MAE)**.

| Model             | MAE         |
| ----------------- | ----------- |
| XGBoost           | **1480.58** |
| LightGBM          | 1540.12     |
| Random Forest     | 1562.97     |
| Linear Regression | 2137.88     |

**XGBoost achieved the best performance**, improving forecasting accuracy by roughly **30% compared to Linear Regression**.

Tree-based ensemble models outperform linear models because retail demand is influenced by **complex nonlinear interactions between promotions, seasonality, and store characteristics**.

---

# Model Results

## Actual vs Predicted Weekly Sales

![Actual vs Predicted](src/actual-vs-predicted-weekly-sales.png)

The predicted values closely follow the actual sales trend, showing that the model successfully captures seasonal demand patterns.

---

# Feature Importance

![Feature Importance](src/global-feature-importance.png)

Lagged sales variables and promotional markdowns are among the strongest predictors of weekly demand.

---

# Promotion Impact Analysis

![Promotion Impact](src/promotion-impact-specifically.png)

Promotional markdowns show a clear influence on weekly sales performance, highlighting the importance of marketing strategies in retail forecasting.

---

# Model Explainability (SHAP)

![SHAP Global](src/shap-bar-plot.png)

SHAP analysis provides interpretability for the XGBoost model and identifies the features contributing most strongly to predictions.

### SHAP Dependence Plots

![SHAP Dependence 1](src/shap-dependance-plot-1.png)

![SHAP Dependence 2](src/shap-dependance-plot-2.png)

![SHAP Dependence 3](src/shap-dependance-plot-3.png)

These plots illustrate how key variables influence the predicted sales values.

---

# SQL Analysis

Several SQL queries were created to support business analysis:

* Department performance
* Holiday vs non-holiday sales comparison
* Monthly sales trends
* Top performing stores
* Weekly revenue trends

These queries simulate how analysts would explore retail datasets in real-world business environments.

---

# Power BI Dashboard

The Power BI dashboard allows users to explore:

* Weekly sales trends
* Store performance comparisons
* Department revenue distribution
* Holiday vs non-holiday sales
* Actual vs predicted sales

## 📊 Interactive Dashboard

Click below to explore the interactive report:

➡️ **[View Power BI Dashboard](https://app.powerbi.com/links/QStJ7LapfL?ctid=c986676f-9b39-4d08-b4f8-a668e0e8c6a5&pbi_source=linkShare)**

---

# Repository Structure

```
WALMART-SALES-FORECASTING
│
├── data
│   ├── train.csv
│   ├── features.csv
│   └── stores.csv
│
├── notebooks
│   ├── 01_data_loading & EDA.ipynb
│   ├── 02_modeling.ipynb
│   └── 03_results_analysis.ipynb
│
├── outputs
│   ├── walmart_clean_data.csv
│   └── walmart_predictions.csv
│
├── powerbi
│   └── walmart-sales-forecasting.pbix
│
├── sql
│   ├── Join Tables.sql
│   ├── Weekly Revenue Trend.sql
│   ├── Monthly Sales Trend.sql
│   ├── Department performance.sql
│   ├── Holiday vs non-holiday sales.sql
│   └── Top Stores.sql
│
├── src
│   ├── actual-vs-predicted-weekly-sales.png
│   ├── global-feature-importance.png
│   ├── promotion-impact-specifically.png
│   ├── shap-bar-plot.png
│   ├── shap-dependance-plot-1.png
│   ├── shap-dependance-plot-2.png
│   ├── shap-dependance-plot-3.png
│   └── walmart-sales-forecasting-dashboard.png
│
├── .gitignore
└── README.md
```

---

# Project Workflow

Step 1 — Load and clean data using **Python**

Step 2 — Perform exploratory data analysis (EDA)

Step 3 — Engineer time-based and lag features

Step 4 — Train and benchmark machine learning models

Step 5 — Evaluate model performance and interpret results using SHAP

Step 6 — Export processed datasets for visualization

Step 7 — Build interactive **Power BI dashboard**

---

# Author

Emma Tran

Aspiring Data Analyst
Python | SQL | Power BI | Machine Learning
