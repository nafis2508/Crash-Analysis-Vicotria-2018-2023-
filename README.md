Crash Analysis in Victoria (2018–2023)
Overview

This project explores patterns and severity factors in road crashes across Victoria, Australia between 2018 and 2023. The analysis identifies temporal trends, geographic hotspots, demographic risk factors, and vehicle-related influences on crash severity. The findings support data-driven road safety strategies and policy design.

Objectives

The main goals of this analysis were to:

Examine monthly crash trends and severity changes across the study period.

Map geographic hotspots and highlight high-risk regions.

Analyse crash severity by demographic factors such as age, gender, and safety compliance.

Explore how vehicle body style and speed environment contribute to crash outcomes.

Apply ethical and transparent data visualisation practices to communicate insights effectively.

Tools and Technologies

Tableau Desktop – interactive dashboards and visual analytics

Python (Pandas, NumPy) – data cleaning and transformation

CSV & Hyper Extracts – cleaned and optimised data sources

Excel – initial validation and review

Datasets

vic_road_crash_data_cleaned.csv – crash-level data (date, time, location, severity, conditions)

vehicle_cleaned.csv – vehicle information (manufacture year, body style, registration state)

person_cleaned.csv – demographic details (age, sex, road user type, helmet/seatbelt use)

Each dataset was linked in Tableau using the field Accident No for multi-level analysis across crashes, vehicles, and persons.

Data Preparation

Converted and standardised date/time fields for trend analysis.

Cleaned missing or invalid values (e.g., 85 missing accident times removed).

Derived Year, Month, Hour, and a calculated field for COVID Period:

IF YEAR([Accident Date]) < 2020 THEN "Pre-COVID"
ELSEIF YEAR([Accident Date]) = 2020 THEN "During COVID"
ELSE "Post-COVID"
END


Verified latitude and longitude for accurate mapping.

Dropped unused columns such as vehicle_power.

Used Tableau’s Data Interpreter for additional cleaning.

Key Visualisations and Insights

Monthly Crash Count & % Severe Crashes – Crashes dropped sharply during 2020 (COVID lockdowns) but recovered post-pandemic; severity proportion remained stable.

Crash Hotspots Map – Dense clusters in Melbourne and Geelong; rural crashes less frequent but more fatal due to speed and delayed emergency access.

Severity by Age, Gender & Safety Compliance – Male drivers aged 22–39 most at risk; fatality risk strongly linked to not wearing helmets or seatbelts.

Crash Severity by Speed Zone – 60 km/h urban zones saw the most crashes, but fatality rates rose sharply above 80 km/h.

Crash Severity by Vehicle Body Style – Sedans dominate crash counts; utes, vans, and motorcycles show higher fatality ratios relative to fleet size.

Ethical Considerations

Three ethical principles guided this analysis:

Accuracy: Ensured data cleaning and truthful visual representation.

Fairness: Avoided bias in demographic grouping and visual emphasis.

Common Good: Focused on public awareness, road safety improvement, and responsible communication of findings.

Conclusion

Crash frequency declined during COVID-19 but rose again afterward. Urban centres had higher crash volumes, while rural areas faced greater fatality risk. Male drivers aged 22–39 and unrestrained or unhelmeted riders were most vulnerable. Findings emphasise the need for targeted enforcement, infrastructure improvement, and behavioural safety programs.

Repository Structure
Crash_Analysis_Project/
├── Cleaned Datasets/
├── Cleaning Python Notebooks/
├── Crash_Analysis.twbx
├── Crash_Analysis.hyper
├── Final_Report.pdf
└── README.md

Author

Muntasir Md Nafis
Master of Business Analytics – Macquarie University
📧 md.nafis08@gmail.com
