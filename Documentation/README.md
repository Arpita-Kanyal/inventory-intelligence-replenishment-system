# Inventory Intelligence & Replenishment System

## 1. Project Overview

The Inventory Intelligence & Replenishment System is a data analytics project designed to improve inventory visibility and support data-driven replenishment decisions.

The project analyses inventory levels, inventory value, supplier contributions, and reorder requirements to help identify low-stock products and determine replenishment quantities.

It uses **Microsoft Excel, SQL, and Power BI** to demonstrate an end-to-end inventory analysis workflow.

## 2. Business Problem

Businesses need to maintain sufficient inventory to meet operational requirements while avoiding unnecessary stock accumulation.

This project addresses key inventory management questions:

- What is the total inventory value?
- Which products have stock levels at or below their reorder levels?
- How much additional stock is required?
- Which categories and suppliers account for the highest inventory value?
- Which products require replenishment attention?

## 3. Tools & Technologies

- **Microsoft Excel:** Inventory tracking, lookup functions, category analysis, low-stock reporting, and replenishment calculations.
- **SQL:** Data querying, aggregation, and inventory analysis.
- **Power BI:** Interactive dashboards, KPI cards, category analysis, and replenishment visualisations.
## 3.1 Dataset Description

The project uses a structured inventory dataset containing 30 products across 6 product categories and 11 suppliers.

The dataset includes information such as:
- Product name and category
- Supplier details
- Current stock levels
- Reorder levels
- Inventory value
- Suggested replenishment quantities

## 3.2 Assumptions

- The dataset is used for analytical and demonstration purposes.
- Reorder requirements are identified by comparing current stock with reorder levels.
- Products with current stock at or below their reorder level are flagged for replenishment.
- Suggested order quantities are based on the replenishment logic defined in the dataset.



## 4. Project Components

### Excel Analysis
- Inventory tracking and stock status identification.
- Product lookup using XLOOKUP.
- Category-wise inventory value analysis.
- Dynamic low-stock report using FILTER.
- Supplier-wise reorder summary.
- Replenishment quantity calculations.

### SQL Analysis
- Inventory value analysis.
- Category-wise and supplier-wise aggregation.
- Product-level analysis.
- Low-stock identification and replenishment analysis.

### Power BI Dashboards
- Inventory Dashboard.
- Replenishment Analysis.

## 5. Key Findings

- Total inventory value: ₹235,595.
- Total products: 30.
- Total suppliers: 11.
- Low-stock products: 24.
- Total suggested replenishment quantity: 2,674 units.

## 6. Project Files

- Excel workbook: Inventory analysis and replenishment calculations.
- SQL file: Inventory analysis queries.
- Power BI file: Interactive dashboards.
- Screenshots: Dashboard previews.

## 7. Business Value

The project demonstrates how inventory data can be transformed into actionable insights through structured analysis and visualisation. It supports better stock monitoring, identification of replenishment requirements, and supplier-level inventory analysis.

## 8. Replenishment Logic

The project identifies products that require replenishment by comparing current stock with their defined reorder levels.

- **Reorder condition:** Current Stock ≤ Reorder Level
- **Stock Status:** Products meeting the reorder condition are flagged as REORDER; others are classified as OK.
- **Suggested Order Quantity:** The additional quantity required is calculated using the replenishment logic defined in the inventory dataset.

This helps highlight products requiring attention and supports more structured replenishment planning.

## 9. Dashboard Previews

### Inventory Dashboard

![Inventory Dashboard](../04_Screenshots/Inventory_Dashboard.png)

### Replenishment Analysis

![Replenishment Analysis](../04_Screenshots/Replenishment_Analysis.png)

---

**Tools:** Microsoft Excel | SQL | Power BI  
**Domain:** Supply Chain Management | Inventory Management | Data Analytics