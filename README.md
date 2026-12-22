# Lullwater Birding Analysis

An end-to-end data analytics project using MySQL, Python, and Tableau to identify the best time for a beginner bird walk at Lullwater Preserve at Emory University.

## Project Overview

As Vice President of the Emory Birding Club, I wanted to use historical observational data from eBird to inform our event planning. In particular, we wanted to host a beginner bird walk to introduce birding to those with little or no prior experience. The walk would be hosted at [Lullwater Preserve](https://ebird.org/hotspot/L2295109), which is located within Emory University.

**Research Question: When is the best time for the Emory Birding Club to host a beginner bird walk at Lullwater Preserve during the Spring 2027 semester?**

I created the following three metrics to quantify birding opportunities:

| Metric | Definition | Motivation |
| --- | --- | --- |
| Median Species Richness | The median number of distinct species reported per checklist. | Higher species richness provides more opportunities for beginners to observe a greater variety of birds. |
| Mean Waterbird Richness | Average number of distinct waterbird species reported per checklist. | Waterbirds are often easier for beginners to observe because they tend to be larger and less mobile than woodland birds. |
| Flock Frequency | Percentage of checklists that reported at least 15 individuals of any single species. | Large groups of birds can be easier and more exciting for beginners to notice. |

## Deliverables

### 1. Interactive Dashboard

Using the three birding metrics, the dashboard compares birding opportunities across different months and times of day.

[View the full interactive dashboard on Tableau Public.](https://public.tableau.com/app/profile/michael.hu4136/viz/BirdingatLullwaterPreserve/Dashboard)

![Lullwater Birding Analysis Dashboard](images/lullwater_dashboard.png)

### 2. Exploratory Data Analysis Jupyter Notebook

The notebook documents my detailed process, including the data validation, exploratory daa analysis, birding metric calculations and visualizations, and final recommendations.

[View the Jupyter notebook.](analysis/lullwater_eda.ipynb)

## Data Description

- Source: [eBird Basic Dataset (EBD)](https://ebird.org/about/download-ebird-data-products), Cornell Lab of Ornithology
- Original geographic scope: DeKalb County, Georgia, United States
- Date range: January 2022 - December 2026

The original download included two datasets:
- Checklist-level data (Sampling Event Data): One row per checklist, containing information such as observation date, start time, duration, distance traveled, and number of observers.
- Species-level data (eBird Basic Dataset): One row per species observation within a checklist, containing information such as species name and reported observation count.

The datasets were joined using a shared checklist identifier, and the final dataset size was 573 checklists and 11,837 species observations.

## Tools and Technologies
- MySQL: Data storage, filtering, common table expressions (CTEs), deduplication, relational joins
- Python (pandas, Matplotlib, Seaborn): Data cleaning, exploratory data analysis, data visualization
- Tableau Public: Data visualization and interactive dashboard
- Git and GitHub: Version control and project documentation

## Methodology

### 1. Data Processing: MySQL
- Created tables and imported two datasets: one containing a row for every checklist, and one containing a row for every observation in every checklist.
- Filtered observations to Lullwater Preserve from January-May, with start times between 8 AM and 8 PM and a checklist duration of 2 hours or less.
- Retained only complete checklists with the traveling observation type.
- Deduplicated share checklists to avoid counting the same event multiple times.
- Joined the two tables for further analysis.

### 2. Exploratory Data Analysis: Python
- Validated data quality and examined missing and nonnumeric values.
- Created temporal features, including month and time blocks relevant to my analysis.
- Examined checklist distribution and differences in observer effort as possible confounders.
- Calculated and visualized three birding metrics across months and time blocks.
- Prepared datasets for visualization in Tableau using Python script.

### 3. Data Visualization: Tableau
- Established relationship between two tables and displayed overall dataset statistics with KPI Cards.
- Developed an interactive dashboard using filters, actions, and Dynamic Zone Visibility to compare the three metrics across months and times of day.
- Visualized patterns in species richness, waterbird richness, and flock frequency using bar graphs, line charts, and heatmaps.

## Key Findings
- Median species richness was relatively consistent across the five months, suggesting that mean waterbird richness and flock frequency may be more useful in selecting a month.
- Checklists starting between 8 AM-12 PM generally report the greatest variety of bird species. However, morning checklists also generally have longer durations and greater distances traveled, potentially contributing to higher species richness.
- Checklists starting between 2-6 PM tend to have higher waterbird richness and flock frequency.

## Recommendations
| Recommended Time | Median Species Richness | Mean Waterbird Richness | Flock Frequency | Best For |
| --- | ---: | ---: | ---: | --- |
| **February, 4–6 PM** | 23 | 3.8 | 80.0% | Overall balance |
| January, 8–10 AM | 26.5 | 3.4 | 64.3% | Maximizing species richness |
| May, 4–6 PM | 20 | 3.4 | 72.7% | Late-semester walk |
| March, 4–6 PM | 21 | 3.2 | 65.0% | Alternative mid-semester walk |

The top recommendation is **February, 4-6 PM**, which provides a balance of relatively high species richness, waterbird richness, and flock frequency. An afternoon walk may also be more accessible to students.

January mornings are preferable if the goal is to maximize species richness, while March and May afternoons provide alternatives for walks scheduled later in the semester.

When planning the event, we should also account for the amount of daylight, weather, and student schedules.

## Limitations
1. Sampling bias - the data from eBird is from voluntarily submitted checklists and not randomly sampled. 
2. Unequal sample sizes - some time of day and month combinations have substantially fewer checklists than others. For example, January 8-10 AM and 10 AM-12 PM.
3. Observer effort - morning checklists generally have longer durations and greater distances traveled, potentially contributing to higher species richness.
4. Metric limitations - higher observation counts do not necessarily indicate flocking behavior. Waterbird richness also do not guarantee easy to see birds.
5. Environmental factors - the data does not take into account daylight, weather, pollen count, and other conditions.
6. Observer experience - experienced birders may report birds based on sound, instead of visual observations. They may also identify more birds in general.

## Acknowledgments

This project uses eBird data provided by the Cornell Lab of Ornithology and is made possible by the contributions of the eBird community.