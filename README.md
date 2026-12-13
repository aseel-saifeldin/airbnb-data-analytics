# Airbnb Data Analysis Project

## Project Overview

This project analyses Airbnb listing and review data using **MySQL** and **Power BI**. The aim is to explore differences across cities, understand listing and property patterns, compare prices and guest ratings, and examine review activity over time.

The project was completed as part of **AnalystLab Africa – Track A**.

## Power BI Dashboard

The Power BI dashboard is saved as `Airbnb_Power_BI.pbix`. It contains four pages, each focusing on a different part of the Airbnb data.

**Documentation Note:** The dashboard file could not be opened during the documentation process. Therefore, the exact visuals, data relationships, and DAX measures have not been independently checked.

### Dashboard Pages

**1. Market Overview**

Explores the Airbnb market across cities, including listing counts, districts, neighbourhoods, room types, and property types.

**2. Pricing & Property Analysis**

Compares property prices and guest ratings across cities, room types, and property types. It also considers prices in local currencies and USD.

**3. Host Performance**

Covers host information such as Superhost status, response behaviour, and the number of listings managed by hosts. Some host information was cleaned in SQL, but further analysis is needed to fully assess host performance.

**4. Review Activity & Listing Engagement**

Examines guest review activity over time, including monthly and yearly patterns.

## Key Analysis Questions

The analysis was designed to explore questions such as:

- Which cities have the highest and lowest numbers of Airbnb listings?
- Which neighbourhoods and property types are most common?
- How do listing prices differ between cities?
- Do guest ratings vary across room types and property types?
- How does review activity change over time?
- Which months have the highest review activity?

The numerical results should be checked against the final SQL outputs before being used in a formal presentation or business decision.

## Business Recommendations

The analysis can help Airbnb hosts and people interested in the rental market understand differences in listing supply, property types, prices, ratings, and guest review activity.

More detailed recommendations are provided in `Business_Recommendations.md`. Recommendations should be interpreted in light of the project limitations and verified against the final query results where necessary.

## Project Files

The project repository is expected to contain the following files:

| File | Description |
|---|---|
| `MYSQL-Airbnb.sql` | SQL code used for importing, cleaning, and analysing the data |
| `Airbnb_Power_BI.pbix` | Power BI dashboard |
| `README.md` | Project introduction, dashboard overview, and instructions |
| `KPI_Definitions.md` | Explanation of the main KPIs and metrics |
| `Data_Quality_Assessment.md` | Notes about data cleaning and data quality issues |
| `Executive_Summary.md` | Summary of the project |
| `Business_Recommendations.md` | Business recommendations based on the analysis |
| `Data_Dictionary.md` | Descriptions of the main tables and fields |

## How to Run the Project

To explore the project on your own computer:

1. Install MySQL 8 and Power BI Desktop.
2. Download the original CSV files: `Listings 4.csv` and `Reviews.csv`.
3. Update the file paths in the SQL script to match the locations where the CSV files are saved on your computer.
4. Enable local file loading in MySQL, if required by the import method used in the script.
5. Run the SQL script in sections and in the correct order.
6. Open `Airbnb_Power_BI.pbix` in Power BI Desktop and connect it to your local MySQL database if required.

The SQL script was developed step by step during the project. Some sections are repeated, and a few statements may need adjustments before the script can run from beginning to end. Refer to `Data_Quality_Assessment.md` for further details.

## Project Limitations

The following issues were identified and still require further checking:

- The Power BI dashboard visuals, DAX measures, and data relationships have not been independently verified.
- Final numerical SQL outputs should be checked before publishing specific findings.
- The median price query uses syntax that is not supported by MySQL as currently written and needs revision.
- Some SQL sections are repeated, and a few statements contain errors.
- Duplicate records were identified, but they were not removed from the dataset.
- Two review tables, `Review` and `reviews`, exist in the database. It has not been confirmed which table is connected to the dashboard.
- Exchange rates were entered manually using 31 December 2019 as the reference date. They may not represent exchange rates for other dates.

## Data Dictionary

## 1. Listings Data

The listings data contains information about Airbnb properties, hosts, locations, prices, property categories, and guest ratings.

| Field | Description |
|---|---|
| `listing_id` | Unique identifier for an Airbnb listing |
| `name` | Name or title of the listing |
| `host_id` | Identifier of the host managing the listing |
| `host_since` | Date the host joined Airbnb |
| `city` | City where the listing is located |
| `district` | District associated with the listing, where available |
| `neighbourhood` | Neighbourhood associated with the listing |
| `property_type` | Category or type of property |
| `room_type` | Type of accommodation offered, such as an entire place or private room |
| `price` | Listed price in the source data; confirm currency and pricing period before comparing |
| `review_scores_rating` | Overall guest rating recorded for the listing |
| `host_is_superhost` | Indicates whether the host is identified as a Superhost, if included |
| `host_response_time` | Host response-time category, if included |
| `host_response_rate` | Host response rate, if included |
| `host_listings_count` | Number of listings associated with the host, if included |

## 2. Reviews Data

The reviews data contains records of guest reviews associated with listings.

| Field | Description |
|---|---|
| `listing_id` | Identifier of the listing being reviewed |
| `review_id` | Unique identifier for a review |
| `date` | Date the review was submitted |
| `reviewer_id` | Identifier of the reviewer |

## 3. Common Analysis Measures

| Measure | Description |
|---|---|
| Listing Count | Number of listings included in a selected group |
| Average Price | Average listed price for the selected group; currency and period must be consistent |
| Average Rating | Average recorded guest rating for the selected group |
| Review Count | Number of review records in the selected period or group |
| Review Coverage | Percentage of listings with a recorded rating out of all listings in the selected group |
| Host Listing Count | Number of listings managed by a host, based on the relevant host field |

## 4. Data Interpretation Notes

- Confirm the exact column names and data types in the final MySQL tables before using this dictionary as a schema reference.
- Some district values may be missing. District-level analysis should mention this limitation.
- A listing's average rating is different from the number of reviews it has received.
- Review coverage measures the share of listings with a recorded rating. It does not directly measure the percentage of guests who submit reviews.
- Review counts indicate review activity; they are not a direct measure of bookings, occupancy, or revenue.
- Confirm the currency and time basis of `price` before comparing prices across cities.
- Exchange rates in this project were entered manually using 31 December 2019 as the reference date. Converted values may not reflect exchange rates on other dates.
- Host-related fields should be checked for missing values and consistency before drawing conclusions about host performance.
