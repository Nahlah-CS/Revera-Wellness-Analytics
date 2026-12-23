# Revera | End-to-End Wellness Data Analytics

## Overview

Revera connects physical activity, recovery, nutrition, and emotional wellbeing. This project builds the analytics layer behind the app: a relational database and an interactive Power BI dashboard for exploring how users move, sleep, eat, and feel.

The project follows an end-to-end data analytics workflow, from synthetic data generation using Python and database management with MySQL to SQL analysis, data modeling, DAX calculations, and interactive dashboard development using Power BI.

The dataset includes:

- **50 users**
- **9 relational tables**
- **4,500 daily progress records**
- **2,197 workout sessions**
- **3,331 mood logs**
- **3,154 meal logs**

The dashboard focuses on four key analytical questions:

1. Which workout types do users log most, how long do sessions last, and how many calories do they burn?
2. How do sleep, stress, and mood relate to daily physical activity?
3. What do users eat, and how do calories and macronutrients vary across meal types?
4. Do the results reconcile between the database and the Power BI dashboard?

## Key Findings

All findings are descriptive associations and do not imply causation.

- **Workout Activity:** Workout types are logged at similar frequencies, ranging from 318 Full Body Workout sessions to 389 HIIT Workout sessions. Average workout duration is 30.6 minutes, with no session exceeding 45 minutes.
- **Calories Burned:** Full Body Workout (approximately 315 kcal) and Strength Training (approximately 279 kcal) have the highest average calories burned per session, while Stretching has the lowest (approximately 106 kcal).
- **Mood & Activity:** Mood logs are distributed relatively evenly across the five mood categories (642–711 logs). Average daily steps remain close across moods, ranging from approximately 8,200 to 8,400 steps.
- **Sleep Patterns:** Average sleep duration is approximately 7.2 hours. Around 46% of user-days fall within the 6–8 hour range, 32% exceed 8 hours, and 22% are below 6 hours.
- **Stress & Activity:** Average daily steps are similar across Low, Medium, and High stress levels (approximately 8.2K–8.3K), showing no clear association between stress level and step count.
- **Nutrition:** Breakfast accounts for 52% of the 3,154 meal logs, followed by Lunch (32%) and Dinner (16%). The average logged meal contains approximately 435 kcal, 28.6 g of protein, and 42.0 g of carbohydrates.

## Tools & Technologies

- **Python:** Synthetic Data Generation
- **SQL:** Data Analysis and Querying
- **MySQL:** Relational Database Management
- **Power BI:** Data Modeling and Visualization
- **DAX:** Measures and KPIs
- **Figma:** Dashboard UI Design

## Dataset Overview

The project uses synthetic wellness data organized into nine relational tables:

1. `Users`
2. `Daily_Progress`
3. `Mood`
4. `Workouts`
5. `Meals`
6. `Meal_Ingredients`
7. `Meal_Recipe`
8. `User_Meals`
9. `Meal_Logs`

The database is named `revera_db` and includes relationships between the relevant tables to support integrated analysis across wellness activities and nutrition.

## Project Workflow

### 1. Synthetic Data Generation — Python

- Generated synthetic wellness datasets using Python.
- Simulated user profiles, daily progress, mood logs, workout sessions, and meal records.
- Prepared the datasets for relational database storage and analysis.

### 2. Database Design & SQL Analysis — MySQL

- Organized the generated datasets into a relational database.
- Established foreign key relationships between tables.
- Used SQL queries, JOINs, aggregate functions, subqueries, CASE statements, and CTEs to explore wellness patterns.
- Analyzed physical activity, mood, sleep, stress, workout performance, and nutrition.

### 3. Data Modeling & Visualization — Power BI

- Connected the database data to Power BI.
- Developed a data model with a dedicated Date Table and configured table relationships.
- Created DAX measures and KPIs.
- Built a four-page interactive dashboard to communicate the analytical findings.

## Dashboard Overview

The Power BI dashboard consists of four analytical pages:

### 1. Overview
Provides a high-level summary of key wellness indicators and overall activity patterns through KPIs and visualizations.

### 2. Progress
Explores daily progress, physical activity, sleep duration, stress levels, and wellness trends.

### 3. Workouts
Analyzes workout frequency, workout types, duration, calories burned, and patterns across mood categories.

### 4. Meals
Explores meal selections, calorie intake, meal types, and nutritional patterns, including macronutrients.

## Dashboard Design

The dashboard interface was designed in Figma, following Revera's visual identity through a dark theme, mint green accent (`#6BBF8A`), and a clean, card-based layout.

Explore the full app design case study on [Behance](https://www.behance.net/gallery/240789659/Revare-Mental-and-Physical-Fitness-App).

## Dashboard Preview

### Overview
![Overview Dashboard](Overview.png)

### Workouts
![Workouts Dashboard](Workouts.png)

### Progress
![Progress Dashboard](Progress.png)

### Meals
![Meals Dashboard](Meals.png)

## Data Validation

Data validation was included as part of the analytical workflow to check consistency between the MySQL database results and the Power BI dashboard calculations.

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

## Disclaimer

This project uses synthetic data generated for educational and portfolio purposes. It does not contain real personal or medical records. The findings are descriptive and exploratory and should not be interpreted as medical advice or evidence of causal relationships.

## Author

**Nahlah Mohammed**

[Portfolio](https://nahlahportfolio.framer.website/) | [GitHub](https://github.com/Nahlah-CS)

## License

This project is licensed under the Apache License 2.0. See the [LICENSE](LICENSE) file for details.
