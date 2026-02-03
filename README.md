🚴 Bike Ride Data Analysis using SQL

📌 Project Overview



This project focuses on analyzing a bike-sharing dataset using SQL to answer practical, business-oriented questions.

The goal is to move beyond basic query writing and demonstrate analytical thinking, data validation, and insight generation.



The analysis simulates how a data analyst would explore ride behavior, station usage, and user growth patterns in a real-world scenario.



📂 Dataset Description



The project uses three CSV files:



1\. rides.csv

* Transactional ride-level data.
* ride\_id – Unique ride identifier
* user\_id – User who took the ride
* start\_station\_id, end\_station\_id – Station identifiers
* start\_time, end\_time – Ride timestamps
* distance\_km – Distance traveled (in kilometers)



2\. users.csv

* User-level information.
* user\_id – Unique user identifier
* username
* age
* membership\_level – Casual / Membership tier
* created\_at – Account creation date



3\. stations.csv

* Station master data.
* station\_id – Unique station identifier
* station\_name
* capacity
* latitude, longitude



🛠 Tools \& Technologies



1. MySQL
2. SQL concepts used:

* JOIN
* CASE
* Aggregate functions
* Date \& time functions
* Common Table Expressions (CTEs)
* Window functions (LAG)



🔍 Analysis Performed

1\. Data Exploration

&nbsp;	Total records in each table

&nbsp;	Ride distance and duration summary statistics



2\. Data Quality Checks

&nbsp;	Detection of very short rides (possible false starts)

&nbsp;	Zero-distance rides



3\. User Segmentation Analysis

&nbsp;	Ride count, average distance, and duration by membership level



4\. Time-Based Analysis

&nbsp;	Peak riding hours during the day



5\. Station Performance

&nbsp;	Most popular starting stations

&nbsp;	Net bike flow per station (arrivals vs departures)



6\. Ride Categorization

&nbsp;	Classification of rides into:

&nbsp;	Short (<10 minutes)

&nbsp;	Medium (11–30 minutes)

&nbsp;	Long (>30 minutes)



7\. User Growth Analysis

&nbsp;	> Month-over-month user signup growth using window functions

