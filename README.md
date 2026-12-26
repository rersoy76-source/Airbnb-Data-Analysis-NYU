# Airbnb Data Analysis – NYU

Workintech Sprint 206 · BigQuery GoogleSQL · Data Studio

[**Explore the interactive dashboard**](https://datastudio.google.com/reporting/9f941cf5-729c-4bf7-86dd-7bad688367e6/page/km4FG) · [**View the PDF**](dashboard/Airbnb-Dashboard.pdf)

[![Airbnb dashboard with listing count, average price, unavailable share, value ratings and four charts](dashboard/Airbnb-Preview.jpg)](https://datastudio.google.com/reporting/9f941cf5-729c-4bf7-86dd-7bad688367e6/page/km4FG)

### Reading the charts

- **Top left · Availability.** More nights were available toward January. The calendar alone cannot separate seasonal demand from booking lead time.
- **Top right · Pricing.** Daily averages briefly exceeded 170 around Christmas and New Year while the December average was 159.22.
- **Bottom left · Value for money.** Excellent-rated listings averaged 140.02 compared with 173.60 for the Good group. The lower-priced group also had fewer available nights as a share of its calendar.
- **Bottom right · Response time.** Listings with replies within an hour had the highest unavailable share. Test whether faster replies improve confirmed bookings before attributing the difference to response speed.

## What distinguishes listings with less calendar availability?

Across 500 listings and 72,101 listing-days, 75.68% of observed dates were unavailable. A blocked night and a booked night can both appear as unavailable. The calendar cannot establish occupancy, revenue or booking counts.

| Comparison | Unavailable listing-days | Difference |
|---|---|---|
| Reply within an hour vs several days or more | 78.31% vs 73.02% | 5.29 percentage points |
| Value rating ≥4.8 vs 4.0 to <4.5 | 78.66% vs 66.23% | 12.43 percentage points |
| Friday and Saturday vs other nights | 76.28% vs 75.44% | 0.84 percentage points |

The mean listed price was 158.02. Weekend prices averaged 160.18 versus 157.16 on other nights. Daily prices peaked around Christmas and New Year. Availability increased toward January. Booking lead time could explain part of this pattern.

**Recommendation**
Test quicker replies and clearer value propositions with comparable listings. Measure confirmed bookings and revenue in the test. Before discounting, check booking pace, local transport capacity, trip purpose and length of stay.

## Reproduce the analysis

1. Use the supplied listing and calendar tables in an EU BigQuery dataset. Replace the project and dataset prefix in the SQL if needed. Run files in numerical order. File 02 creates a new table and deliberately fails if it already exists.
2. Export the final query to Google Sheets and connect the worksheet to Data Studio. Set date to Date and the score, price and flag to numeric fields. Verify decimal parsing against BigQuery.
3. Use distinct listing count, average price, average unavailable flag formatted as percent and average value rating as scorecards. Plot daily price and unavailability separately. Compare unavailability by response time and review segment.

## Scope and limitations

September 9, 2022 through January 31, 2023. The first day has 101 listings and the remaining 144 days have 500 each. September is partial. Listing-day averages weight listings by observed days. Only one shared room and six listings rated below 4 were observed. Treat those groups cautiously.

The SQL consolidates the original interactive queries. Findings come from the recorded BigQuery outputs. Source records are excluded.
