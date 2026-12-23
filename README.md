# Revera | End-to-End Wellness Data Analytics

## Project Overview

Revera is an end-to-end wellness data analytics project that explores patterns across lifestyle habits, physical activity, sleep, mood, stress, workouts, and nutrition.

The project follows a complete data analytics workflow, from synthetic data generation using Python and relational database management with MySQL to SQL analysis, data modeling, and interactive dashboard development using Power BI.

## Tools & Technologies

- **Python:** Synthetic Data Generation
- **SQL:** Data Analysis and Querying
- **MySQL:** Relational Database Management
- **Power BI:** Data Modeling and Visualization
- **DAX:** Measures and KPIs
- **Figma:** Dashboard UI Design

## Dataset Overview

The project uses synthetic wellness data and consists of nine relational tables, including:

- **50** Users
- **4,500** Daily Progress Records
- **2,197** Workout Records
- **3,154** Meal Log Records
- **9** Relational Tables

### Database Tables

1. Users
2. Daily_Progress
3. Mood
4. Workouts
5. Meals
6. Meal_Ingredients
7. Meal_Recipe
8. User_Meals
9. Meal_Logs

## Project Workflow

### 1. Data Generation — Python

Generated synthetic wellness datasets using Python to simulate user activity and lifestyle information, including daily progress, mood, sleep, stress, workouts, and nutrition.

### 2. Database Design & SQL Analysis — MySQL

- Organized the generated datasets into a relational MySQL database named `revera_db`.
- Established foreign key relationships between database tables.
- Performed exploratory data analysis using SQL queries, JOINs, aggregate functions, subqueries, CASE statements, and CTEs.
- Analyzed patterns across mood, physical activity, sleep, stress, workouts, and nutrition.

### 3. Data Modeling & Visualization — Power BI

- Connected the relational database data to Power BI.
- Developed a data model with a dedicated Date Table and configured table relationships.
- Created DAX measures to calculate key performance indicators.
- Designed and developed a four-page interactive dashboard.

## Dashboard Overview

The Power BI dashboard consists of four analytical pages:

### 1. Overview
Provides a high-level summary through key performance indicators and visualizations covering user activity, meal calories, workout distribution, and mood patterns.

### 2. Progress
Explores daily wellness patterns, including physical activity, sleep duration, stress levels, and dietary intake.

### 3. Workouts
Analyzes workout activity, workout types, duration, calories burned, and workout preferences across different mood categories.

### 4. Meals
Explores meal selections, meal types, calorie intake, and nutritional patterns.

## Key Analytical Questions

- How does physical activity vary across different mood categories?
- What is the relationship between sleep duration and physical activity?
- How do sleep patterns differ across stress levels?
- Which workout types are associated with different mood categories?
- What are the most frequently selected meal types and meals?
- How do nutritional intake patterns vary with sleep duration?
- How do daily and monthly activity patterns change over time?

## Repository Structure

```text
Revera-Wellness-Analytics/
│
├── README.md
├── Revera_Dashboard.pbix
├── Revera_Database_Relationships.sql
├── Revera_SQL_Analysis.sql
├── Overview.png
├── Progress.png
├── Workouts.png
└── Meals.png
```

## Dashboard Preview

### **Overview**
![Overview Dashboard](Overview.png)

### **Progress**
![Progress Dashboard](Progress.png)

### **Workouts**
![Workouts Dashboard](Workouts.png)

### **Meals**
![Meals Dashboard](Meals.png)

## Disclaimer

This project uses synthetic data generated for educational and portfolio purposes. It does not contain real personal or medical records. The analysis is intended for exploratory purposes and does not establish clinical or causal relationships.

## Author

**Nahlah Mohammed**

Areas of Focus: Python | SQL | MySQL | Data Modeling | DAX | Power BI | Data Visualization
