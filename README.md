# London Air Quality & ULEZ Expansion Impact Analysis

## Project Overview
This project investigates the historical impact of the Ultra Low Emission Zone (ULEZ) expansion on air quality across London. Using a dataset tracking multiple atmospheric chemical variants, the analysis profiles average pollutant concentrations pre- and post-boundary enforcement. It isolates specific operational hours where toxic emissions exceed statutory safety averages to provide a data-backed audit of public health policy performance.

## Tech Stack Used
* **Advanced Excel:** Preliminary data schema matching, text trim routines, and timestamp mapping.
* **SQL (SQLite Studio):** Global filtering (`WHERE`), conditional threshold analysis (`HAVING`), subquery benchmarking, row limitations (`LIMIT 1`), and aggregate data profiling (`AVG`).
* **Tableau Public:** Executive environmental dashboards, peak rush-hour timeline charts, and automated cross-chart filtering.

## Core SQL Queries & Data Engineering
The production-ready scripts developed for this analysis include:
1. **Pre vs Post Boundary Baselines:** Grouping specific target chemical formulas (`NO`, `NO2`, `NOX`, `PM10`, `SO2`) to calculate precise average changes before and after the expansion.
2. **Pre-ULEZ Toxic Spikes:** Using a `HAVING` clause containing a nested subquery to identify historical hours where Nitrogen Dioxide (`NO2`) spiked above the global database average.
3. **Post-ULEZ Capacity Auditing:** Re-running advanced threshold subqueries against modern timelines to test if policy changes successfully pushed peak hourly spikes down.
4. **Predominant Pollutant Extraction:** Utilizing strict `ORDER BY` and `LIMIT 1` functions to instantly pull out the absolute highest volume chemical compound in both tracking eras.

*All verified scripts can be viewed directly in the `ulez_queries.sql` file in this repository.*

## Key Insights & Business Recommendations
* **Nitrogen Dioxide Reduction:** A comparative analysis proves that Nitrogen Dioxide (`NO2`) dropped substantially from **40.29 µg/m³ down to 29.80 µg/m³** following the ULEZ boundary expansion, signaling a major reduction in toxic vehicle emissions.
* **The Rush-Hour Concentration:** Aggregating data by hour blocks isolates a severe, predictable spike in pollution during the 7:00 AM–8:00 AM window. While the expansion successfully suppressed total volume, peak travel windows still risk pushing past statutory safety benchmarks. *Action Plan: Partner with Transport for London (TfL) to implement staggered workplace/school start times in high-density corridors to flatten peak traffic concentrations.*
* **Predominant Pollutant Tracking:** SQL limit queries prove that Nitrogen Oxide (`NOX`) remains the most predominant compound pre- and post-implementation. *Action Plan: Focus future vehicle scrap page schemes and electric transit funding specifically on light commercial goods vehicles and heavy freight, which contribute heavily to static NOX clusters.*

## Live Interactive Dashboard
View and interact with the full dashboard online here:  
https://public.tableau.com/views/ULEZexpansionImpactonLondonAirquality/Dashboard1?:language=en-GB&:sid=&:redirect=auth&:display_count=n&:origin=viz_share_link
