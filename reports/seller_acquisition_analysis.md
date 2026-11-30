# Seller Acquisition Intelligence
# Executive Summary

## Seller Acquisition Intelligence

### Project Overview

This analysis evaluates seller acquisition performance using the Olist marketplace dataset, focusing on lead-to-deal conversion, acquisition sources, closing duration, seller data integration, and declared monthly revenue.

The analysis covers 8,000 Marketing Qualified Leads (MQLs) and 842 recorded closed deals, combining acquisition and deal information with seller matching and revenue declaration analysis.

### Key Findings

**1. Overall Lead-to-Deal Conversion**

- 842 out of 8,000 MQLs had a recorded closed deal.
- The observed lead-to-deal conversion rate was **10.53%**.
- A total of 7,158 MQLs had no recorded closed deal.

**2. Acquisition Source Performance**

- Organic Search generated the highest number of closed deals, with 271.
- Paid Search recorded a slightly higher conversion rate than Organic Search: 12.30% versus 11.80%.
- The Unknown lead-origin category recorded a 16.29% conversion rate, highlighting an opportunity to improve acquisition-source tracking.
- Social and Email showed comparatively lower observed conversion rates.

**3. Sales Cycle and Closing Speed**

- The average time to close was 48.50 calendar days, compared with a median of 14 days.
- A total of 65.87% of valid closed deals were completed within 30 days.
- Social had the highest average closing duration among the listed acquisition sources, while Other Publicities had the highest median, based on only three deals.
- One record contained a negative closing duration and was excluded from duration statistics without modifying the source data.

**4. Business Segment Distribution**

- Home Decor recorded the highest number of closed deals, with 105.
- Health & Beauty followed with 93 deals.
- The five largest business segments accounted for 49.29% of all recorded closed deals.
- Segment-level lead conversion could not be reliably calculated because business-segment information was unavailable for MQLs without closed deals.

**5. Seller Data Integration**

- Only 380 of 842 seller IDs associated with closed deals matched the main sellers dataset.
- The seller matching rate was 45.13%, leaving 54.87% unmatched.
- This represents a significant data traceability limitation when connecting acquisition outcomes to operational seller records.

**6. Declared Monthly Revenue**

- Only 45 closed deals (5.34%) had positive declared monthly revenue values.
- The remaining 797 deals (94.66%) had recorded values of zero.
- The highest declared monthly revenue was 50,000,000, associated with a Construction Tools, House & Garden deal.
- The currency and reporting basis were not independently verified, so these declarations cannot be treated as confirmed realized revenue.

### Business Recommendations

1. **Improve acquisition-source tracking:** Investigate the Unknown and missing lead-origin records to improve attribution completeness and reporting reliability.

2. **Investigate seller identifier mismatches:** Prioritize reconciliation between seller acquisition records and the operational sellers dataset to improve traceability.

3. **Monitor acquisition and closing metrics together:** Track lead-to-deal conversion alongside closing duration rather than evaluating acquisition sources using deal counts alone.

4. **Improve seller segmentation at the lead stage:** Capture business-segment information for the full MQL population to enable reliable segment-level conversion analysis.

5. **Validate declared revenue information:** Confirm the currency, reporting basis, and collection methodology before using declared monthly revenue for financial or commercial decisions.

### Overall Conclusion

The dataset provides useful descriptive insights into seller acquisition, lead conversion, closing behavior, and seller data integration.

Organic Search contributes the largest number of recorded closed deals, while Paid Search shows a slightly higher observed conversion rate. However, substantial seller identifier mismatches and limited revenue information constrain the ability to evaluate downstream seller performance and financial contribution.

Improving acquisition attribution, seller identifier consistency, lead-level segmentation, and revenue-data validation would strengthen future marketplace acquisition intelligence and decision-making.

### Scope and Interpretation

This report is based on the available historical dataset. Findings are descriptive and do not establish causal relationships, verified seller profitability, or actual marketplace revenue. Data limitations and anomalies are documented in the relevant analytical sections.

## 1. Overall Lead-to-Deal Conversion

**Business Question:** What percentage of Marketing Qualified Leads converted into closed deals?

| Metric | Result |
|---|---:|
| Total MQLs | 8,000 |
| Closed Deals | 842 |
| MQLs Without Recorded Closed Deal | 7,158 |
| Conversion Rate | 10.53% |

**Business Interpretation:**

842 out of 8,000 Marketing Qualified Leads had a recorded closed deal, resulting in an overall lead-to-deal conversion rate of 10.53%.

This is a descriptive measure of the observed dataset and does not necessarily represent the final conversion performance of the sales team.

## 2. Lead Origin Analysis

**Business Question:** Which acquisition sources generate the most closed deals, and which sources have the highest conversion rates?

**Key Findings:**

Organic Search generated the highest number of closed deals (271), while Paid Search achieved a slightly higher conversion rate (12.30% versus 11.80%). The Unknown category recorded a 16.29% conversion rate, highlighting the need for better acquisition-source tracking. Social and Email showed comparatively lower conversion rates in the observed dataset.

These are descriptive findings and do not establish channel profitability or causal performance.

## 3. Monthly Lead Acquisition Cohort Analysis

**Business Question:** How do lead volumes and recorded deal conversion rates vary by the month in which leads first contacted the platform?

**Observed Results:**

- January 2018 recorded 1,141 MQLs and 152 closed deals, with a 13.32% conversion rate.
- March 2018 recorded 1,174 MQLs and 167 closed deals, with a 14.22% conversion rate.
- April 2018 recorded the highest monthly lead volume: 1,352 MQLs, with 183 closed deals and a 13.54% conversion rate.
- May 2018 recorded 1,303 MQLs and 130 closed deals, with a 9.98% conversion rate.
- The highest observed monthly conversion rate was February 2018 at 14.49%.

**Analytical Limitation:**

This is a lead acquisition cohort analysis based on `first_contact_date`, not a monthly count of deals closed by closing date. More recent lead cohorts may have had less time to convert. Therefore, differences between monthly conversion rates should not automatically be interpreted as changes in sales-team performance.

## 4. Time to Close Analysis

**Business Question:** How long does it take for an MQL to become a closed deal?

**Results:**

| Metric | Result |
|---|---:|
| Total Closed Deals | 842 |
| Valid Duration Records | 841 |
| Negative Duration Records | 1 |
| Average Days to Close | 48.50 |
| Median Days to Close | 14 |
| Minimum Days to Close | 0 |
| Maximum Days to Close | 427 |

**Business Interpretation:**

The average time to close was 48.50 calendar days, while the median was 14 days. The substantial difference suggests that some deals took considerably longer to close and influenced the average.

**Data Quality Finding:**

One deal had a negative duration of -2 calendar days. Its recorded first contact date was March 8, 2018, while its won date was March 6, 2018.

The record was retained in the source data but excluded from non-negative duration statistics. The cause of the date inconsistency has not been established.

**Analytical Limitation:**

The duration is calculated using calendar dates, not exact elapsed hours. The results describe recorded closed deals and should not be interpreted as a guaranteed sales-cycle benchmark.

## 5. Deal Closing Time Distribution

**Business Question:** How are closed deals distributed across different closing-duration segments?

**Results:**

| Closing Duration | Closed Deals | Percentage |
|---|---:|---:|
| 0–7 days | 283 | 33.65% |
| 8–30 days | 271 | 32.22% |
| 31–90 days | 137 | 16.29% |
| More than 90 days | 150 | 17.84% |
| **Total valid deals** | **841** | **100.00%** |

**Business Interpretation:**

A total of 554 deals (65.87%) were closed within 30 calendar days of the recorded first contact date. The largest individual segment was 0–7 days, accounting for 283 deals (33.65%).

Meanwhile, 150 deals (17.84%) took more than 90 days to close. This segment may warrant further investigation to understand the characteristics of longer sales cycles.

**Analytical Limitation:**

The analysis includes 841 deals with non-negative date differences. One deal with a negative duration was excluded from duration segmentation but retained in the source data. Duration segments are descriptive and do not establish sales effectiveness or deal profitability.


## 6. Closed Deals by Business Segment

**Business Question:** Which business segments account for the largest share of recorded closed deals?

**Key Findings:**

| Business Segment | Closed Deals | Percentage |
|---|---:|---:|
| home_decor | 105 | 12.47% |
| health_beauty | 93 | 11.05% |
| car_accessories | 77 | 9.14% |
| household_utilities | 71 | 8.43% |
| construction_tools_house_garden | 69 | 8.19% |

The five largest segments account for 415 deals (49.29%) out of 842 recorded closed deals.

One record has a missing business segment (0.12%).

**Business Interpretation:**

Home Decor is the largest segment by recorded closed-deal count, followed by Health & Beauty. The distribution indicates that closed deals are concentrated to some extent in the leading business segments.

**Analytical Limitation:**

These counts describe the composition of closed deals only. They do not measure segment-level lead conversion, seller quality, revenue contribution, or profitability.

### Query 08 — Analytical Limitation

The initial attempt to calculate lead-to-deal conversion by business segment produced a 100% conversion rate for every segment with a recorded closed deal.

This is a data-model limitation rather than evidence of perfect segment-level conversion.

The `business_segment` attribute is available only in the `closed_deals` table. Consequently, MQLs without a closed deal have no business segment available for grouping.

The missing-segment group contains:
- 7,158 MQLs without a recorded closed deal.
- 1 closed deal with a missing business segment.
- 7,159 records in total.

**Conclusion:** A reliable business-segment conversion rate cannot be calculated from the available relationship and attributes. The segment distribution of closed deals can be analyzed, but segment-level conversion requires business-segment information for the full lead population.



## 7. MQL-to-Closed-Deal Relationship Validation

**Business Question:** Are closed-deal records unique by MQL and seller, and are business-segment attributes sufficiently populated?

**Validation Results:**

| Metric | Result |
|---|---:|
| Total closed-deal rows | 842 |
| Unique MQL IDs | 842 |
| Unique Seller IDs | 842 |
| Distinct non-null business segments | 33 |
| Missing business segments | 1 |
| Missing seller IDs | 0 |

**Key Findings:**

- Each closed-deal record has a unique MQL ID.
- Each closed-deal record has a distinct Seller ID.
- The dataset contains 33 distinct non-null business segments.
- One closed-deal record has a missing business segment.
- No seller IDs are missing in the closed-deals table.

**Analytical Limitation:**

Although closed-deal records are unique by MQL ID, the business segment is available only for recorded closed deals. Therefore, the current dataset does not support a reliable business-segment conversion rate across the full MQL population.

Additionally, distinct seller IDs in the closed-deals table do not guarantee that all sellers match the main sellers dataset.



## 8. Closed Deals Seller Matching Analysis

**Business Question:** What proportion of sellers associated with closed deals can be matched to the main sellers dataset?

**Results:**

| Metric | Value |
|---|---:|
| Total closed deals | 842 |
| Matched sellers | 380 |
| Unmatched sellers | 462 |
| Matched percentage | 45.13% |
| Unmatched percentage | 54.87% |

**Key Findings:**

Only 380 out of 842 seller IDs associated with closed deals were matched to the main sellers dataset, representing 45.13%. The remaining 462 seller IDs (54.87%) had no matching record.

**Business Interpretation:**

The high unmatched proportion represents a data integration and traceability limitation between seller acquisition records and the operational seller dataset. It restricts the ability to connect acquisition outcomes with subsequent seller activity.

**Analytical Limitation:**

An unmatched seller ID does not prove that the seller never became operational. The mismatch may reflect differences in dataset coverage, identifier consistency, or other factors that cannot be established from the available data alone. No unmatched records were removed or modified.

## 9. Seller Matching by Business Segment

**Business Question:** Does seller matching coverage differ across business segments?

**Key Findings:**

The highest seller matching percentages were observed in:

| Business Segment | Matched Sellers | Total Deals | Matching Rate |
|---|---:|---:|---:|
| home_appliances | 5 | 7 | 71.43% |
| air_conditioning | 2 | 3 | 66.67% |
| bags_backpacks | 14 | 22 | 63.64% |
| household_utilities | 44 | 71 | 61.97% |
| baby | 6 | 10 | 60.00% |

The lowest matching percentages included:

| Business Segment | Matched Sellers | Total Deals | Matching Rate |
|---|---:|---:|---:|
| jewerly | 0 | 8 | 0.00% |
| other | 0 | 3 | 0.00% |
| perfume | 0 | 2 | 0.00% |
| religious | 0 | 1 | 0.00% |

Home Decor had the highest closed-deal volume (105), but only 41.90% of its seller IDs matched the main sellers dataset (44 matched and 61 unmatched).

Health & Beauty recorded 93 deals, with a matching rate of 48.39% (45 matched and 48 unmatched).

**Business Interpretation:**

Seller matching coverage varies across business segments. High-volume segments such as Home Decor and Car Accessories show substantial unmatched seller counts. This highlights an opportunity to investigate data integration and identifier consistency across acquisition and operational datasets.

**Analytical Limitations:**

- Matching percentages measure identifier coverage, not seller performance or business quality.
- Results for segments with very few deals should be interpreted cautiously.
- A zero matching rate does not prove that the sellers never became operational.
- No records were removed or modified based on matching status.

## 10. Seller Matching by Lead Origin

**Business Question:** Does seller matching coverage vary depending on the lead acquisition source?

**Key Findings:**

The highest seller matching rates were observed in:

| Lead Origin | Matched Sellers | Total Deals | Matching Rate |
|---|---:|---:|---:|
| direct_traffic | 31 | 56 | 55.36% |
| paid_search | 101 | 195 | 51.79% |
| other | 2 | 4 | 50.00% |
| unknown | 81 | 179 | 45.25% |
| organic_search | 113 | 271 | 41.70% |

Organic Search generated the highest number of closed deals (271), but its seller matching rate was 41.70%, with 158 unmatched seller IDs.

Paid Search recorded 195 closed deals and a matching rate of 51.79%.

Other Publicities had no matched sellers among its three recorded deals, but the sample size is too small for a reliable conclusion.

**Business Interpretation:**

Seller matching coverage varies across lead acquisition sources. Direct Traffic and Paid Search showed higher matching percentages than Organic Search in this dataset. However, Organic Search generated the largest number of closed deals.

These results can help prioritize data-quality investigations across acquisition sources.

**Analytical Limitations:**

- Seller matching rate measures identifier coverage, not acquisition profitability or seller quality.
- Results from sources with very few closed deals should be interpreted cautiously.
- These results do not establish that acquisition source causes differences in seller matching.
- No records were removed or modified based on matching status.

## 11. Closed Deals by Lead Origin and Business Segment

**Business Question:** How are closed deals distributed across combinations of lead acquisition sources and business segments, and how many associated sellers can be matched to the main sellers dataset?

**Key Findings:**

The largest source-segment combinations by closed-deal count were:

| Lead Origin | Business Segment | Closed Deals | Matched Sellers |
|---|---|---:|---:|
| organic_search | home_decor | 44 | 17 |
| organic_search | car_accessories | 26 | 10 |
| paid_search | health_beauty | 26 | 15 |
| organic_search | audio_video_electronics | 21 | 11 |
| organic_search | health_beauty | 21 | 10 |
| paid_search | car_accessories | 20 | 8 |
| paid_search | home_decor | 20 | 13 |
| unknown | health_beauty | 20 | 7 |

**Selected Matching Rate Comparisons:**

- Paid Search + Home Decor: 65.00% (13 of 20).
- Paid Search + Health & Beauty: 57.69% (15 of 26).
- Organic Search + Home Decor: 38.64% (17 of 44).
- Organic Search + Car Accessories: 38.46% (10 of 26).
- Organic Search + Handcrafted: 0.00% (0 of 6).

**Business Interpretation:**

Organic Search generated the largest observed source-segment combination in Home Decor, with 44 closed deals. Paid Search also showed substantial deal volume in Health & Beauty and Home Decor.

Seller matching coverage varies across these combinations. For example, Paid Search + Home Decor had a higher matching rate than Organic Search + Home Decor.

These results can help identify acquisition-source and business-segment combinations for further investigation.

**Analytical Limitations:**

- The analysis describes closed deals only; it does not measure lead conversion by source-segment combination.
- Seller matching rate measures identifier coverage, not seller quality or commercial performance.
- Combinations with very few deals should be interpreted cautiously.
- No causal relationship or profitability conclusion can be established from these results.



## 12. Time to Close by Lead Origin

**Business Question:** Does the time required to close a deal vary across lead acquisition sources?

**Key Findings:**

| Lead Origin | Valid Deals | Average Days | Median Days |
|---|---:|---:|---:|
| display | 6 | 10.33 | 8.50 |
| other | 4 | 15.25 | 9.00 |
| direct_traffic | 56 | 31.13 | 10.00 |
| referral | 24 | 32.54 | 18.50 |
| other_publicities | 3 | 39.33 | 35.00 |
| unknown | 179 | 41.29 | 11.00 |
| Missing origin | 14 | 49.21 | 7.50 |
| organic_search | 270 | 50.19 | 14.50 |
| email | 15 | 52.20 | 21.00 |
| paid_search | 195 | 56.60 | 15.00 |
| social | 75 | 60.96 | 30.00 |

**Key Observations:**

- Social had the highest average closing duration among the listed sources, at 60.96 days.
- Other Publicities had the highest median closing duration, at 35 days, but this result was based on only three deals.
- Among the larger lead-origin groups, Social had the highest median closing duration, at 30 days.
- Paid Search had an average of 56.60 days and a median of 15 days.
- Organic Search had an average of 50.19 days and a median of 14.5 days.
- Direct Traffic had an average of 31.13 days but a median of only 10 days.

**Analytical Interpretation:**

The differences between average and median closing durations suggest that some acquisition sources contain deals with substantially longer closing times, which influence their averages.

For example, Direct Traffic has an average of 31.13 days compared with a median of 10 days. This indicates that the average is influenced by longer-duration deals.

**Analytical Limitations:**

- The analysis includes successfully closed deals with non-negative durations only.
- One deal with a negative duration was excluded.
- Sources with small numbers of closed deals should be interpreted cautiously.
- These results describe observed closing durations and do not establish that acquisition source causes faster or slower closing.
- Durations are measured in calendar days rather than exact elapsed hours.

## 13. Closing Speed by Lead Origin

**Business Question:** What proportion of successfully closed deals were closed within 30 calendar days of the lead's first contact, by acquisition source?

**Key Findings:**

| Lead Origin | Valid Deals | Closed Within 30 Days | Closed After 30 Days | Within 30 Days % |
|---|---:|---:|---:|---:|
| display | 6 | 6 | 0 | 100.00% |
| Missing origin | 14 | 11 | 3 | 78.57% |
| other | 4 | 3 | 1 | 75.00% |
| direct_traffic | 56 | 41 | 15 | 73.21% |
| unknown | 179 | 129 | 50 | 72.07% |
| email | 15 | 10 | 5 | 66.67% |
| organic_search | 270 | 175 | 95 | 64.81% |
| paid_search | 195 | 125 | 70 | 64.10% |
| referral | 24 | 15 | 9 | 62.50% |
| social | 75 | 39 | 36 | 52.00% |
| other_publicities | 3 | 0 | 3 | 0.00% |

**Key Observations:**

- Direct Traffic recorded a 73.21% within-30-day closing rate across 56 valid deals.
- Organic Search and Paid Search showed similar results, at 64.81% and 64.10%, respectively.
- Social recorded the lowest within-30-day rate among the larger groups, at 52.00%.
- Display recorded 100%, but this represents only six deals and should not be treated as conclusive evidence of superior performance.
- Other Publicities recorded 0%, based on only three deals.

**Analytical Limitations:**

- The denominator includes successfully closed deals with non-negative durations only. This is not an MQL-to-deal conversion rate.
- Small sample sizes make some source-level percentages unstable.
- The observed differences do not establish that acquisition source causes faster or slower closing.
- Durations are measured in calendar days rather than exact elapsed hours.


## 14. Declared Monthly Revenue by Business Segment

**Business Question:** How are declared monthly revenue values distributed across closed-deal business segments?

### Overall Findings

| Metric | Value |
|---|---:|
| Total closed deals | 842 |
| Deals with positive declared monthly revenue | 45 |
| Deals with zero declared monthly revenue | 797 |
| Percentage with positive declared revenue | 5.34% |
| Percentage with zero declared revenue | 94.66% |

### Selected Business Segment Results

| Business Segment | Total Deals | Positive Revenue Deals | Zero Revenue Deals | Average Positive Revenue | Median Positive Revenue | Maximum Revenue |
|---|---:|---:|---:|---:|---:|---:|
| phone_mobile | 13 | 1 | 12 | 8,000,000.00 | 8,000,000.00 | 8,000,000 |
| construction_tools_house_garden | 69 | 7 | 62 | 7,242,143.71 | 130,000.00 | 50,000,000 |
| pet | 30 | 1 | 29 | 300,000.00 | 300,000.00 | 300,000 |
| other | 3 | 3 | 0 | 208,666.67 | 120,000.00 | 500,000 |
| audio_video_electronics | 64 | 2 | 62 | 135,000.00 | 135,000.00 | 250,000 |
| home_decor | 105 | 6 | 99 | 118,333.33 | 100,000.00 | 300,000 |
| stationery | 13 | 1 | 12 | 100,000.00 | 100,000.00 | 100,000 |
| toys | 20 | 4 | 16 | 64,750.00 | 37,500.00 | 180,000 |
| health_beauty | 93 | 5 | 88 | 59,000.00 | 25,000.00 | 210,000 |
| household_utilities | 71 | 3 | 68 | 54,333.33 | 8,000.00 | 150,000 |
| car_accessories | 77 | 4 | 73 | 46,250.00 | 37,500.00 | 100,000 |
| computers | 34 | 3 | 31 | 35,000.00 | 40,000.00 | 60,000 |

### Key Observations

- Only 45 of 842 closed deals (5.34%) had positive declared monthly revenue values. The remaining 797 deals (94.66%) had recorded values of zero.
- Construction Tools, House & Garden had the highest average positive declared monthly revenue among the segments, at 7,242,143.71. However, its median was only 130,000, while its maximum reached 50,000,000, indicating a substantial difference between the average and median.
- Phone Mobile recorded an average and median of 8,000,000, but this result was based on only one positive-revenue deal.
- Home Decor had the largest number of closed deals (105), but only six had positive declared monthly revenue values.
- Several segments had no positive declared monthly revenue observations.

### Data Quality and Interpretation Notes

- A recorded zero in `declared_monthly_revenue` is treated as a zero value in the source data, not automatically as a missing value or confirmed zero actual revenue.
- For segments with no positive revenue observations, the average and median positive declared revenue are `NULL`, because no qualifying values exist. These results must not be interpreted as zero averages or medians.
- Average and median positive revenue calculations exclude zero values.
- Declared monthly revenue is not verified realized revenue, GMV, or marketplace revenue.
- The currency and reporting basis should be confirmed before making financial comparisons.
- Small numbers of positive observations limit the reliability of segment-level comparisons.

## 15. Highest Declared Monthly Revenue Deals

**Business Question:** Which closed deals have the highest declared monthly revenue values, and do any records indicate unusually high values requiring further investigation?

**Top 15 Results:**

| Rank | Business Segment | Declared Monthly Revenue |
|---:|---|---:|
| 1 | construction_tools_house_garden | 50,000,000 |
| 2 | phone_mobile | 8,000,000 |
| 3 | other | 500,000 |
| 4 | home_decor | 300,000 |
| 5 | pet | 300,000 |
| 6 | audio_video_electronics | 250,000 |
| 7 | construction_tools_house_garden | 250,000 |
| 8 | health_beauty | 210,000 |
| 9 | construction_tools_house_garden | 200,000 |
| 10 | toys | 180,000 |
| 11 | household_utilities | 150,000 |
| 12 | construction_tools_house_garden | 130,000 |
| 13 | home_decor | 120,000 |
| 14 | other | 120,000 |
| 15 | construction_tools_house_garden | 100,000 |

**Key Observations:**

- The highest declared monthly revenue value was 50,000,000 in the Construction Tools, House & Garden segment.
- The second-highest value was 8,000,000 in Phone Mobile.
- The highest value is 6.25 times the second-highest value, indicating a substantial gap.
- Construction Tools, House & Garden appeared five times in the top 15 records.
- These records help identify unusually high declared values but do not establish actual realized revenue.

**Record Requiring Further Investigation:**

- MQL ID: `6a10f542e6f79265c34a405dbc928e37`
- Seller ID: `6fcc97197c64771f3c18aea3aa9d3913`
- Business Segment: `construction_tools_house_garden`
- Won Date: `2018-10-24`
- Declared Monthly Revenue: `50,000,000`

**Analytical Limitations:**

- High values are not automatically errors or invalid records.
- No values were removed or modified.
- The currency and reporting basis have not yet been independently verified.
- Declared monthly revenue should not be interpreted as verified realized revenue or marketplace revenue.

## 16. Investigation of the Highest Declared Revenue Deal

**Business Question:** What characteristics are associated with the deal reporting the highest declared monthly revenue value?

**Investigated Record:**

| Field | Value |
|---|---|
| MQL ID | `6a10f542e6f79265c34a405dbc928e37` |
| Seller ID | `6fcc97197c64771f3c18aea3aa9d3913` |
| Won Date | 2018-10-24 19:33:34 |
| Business Segment | construction_tools_house_garden |
| Lead Type | industry |
| Lead Behaviour Profile | cat |
| Business Type | manufacturer |
| Declared Product Catalog Size | 10 |
| Declared Monthly Revenue | 50,000,000 |

**Key Observations:**

- The record belongs to the Construction Tools, House & Garden segment.
- The declared business type is manufacturer.
- The declared product catalog size is 10.
- The declared monthly revenue is 50,000,000, the highest value identified in Query 17.
- The combination of a high declared revenue and a relatively small declared catalog size warrants further validation.

**Analytical Decision:**

The record is retained without modification or deletion. It is classified as a high-value record requiring further validation, not as a confirmed data error.

**Data Limitations:**

- The currency and reporting basis of the declared revenue have not been independently verified.
- The record alone does not establish whether the declared amount is accurate or erroneous.
- Declared monthly revenue is not verified realized revenue or marketplace revenue.



## 17. Declared Monthly Revenue Distribution

This analysis examines how closed deals are distributed across declared monthly revenue ranges.

### Revenue Distribution

| Declared Monthly Revenue Range | Deal Count | Percentage |
|---|---:|---:|
| Zero | 797 | 94.66% |
| 1–9,999 | 7 | 0.83% |
| 10,000–99,999 | 19 | 2.26% |
| 100,000–999,999 | 17 | 2.02% |
| 1,000,000–9,999,999 | 1 | 0.12% |
| 10,000,000+ | 1 | 0.12% |
| **Total** | **842** | **100.01%*** |

*The percentage total differs slightly from 100% due to rounding.*

### Key Observations

- **Zero-declared revenue dominates:** 797 out of 842 closed deals (94.66%) have a declared monthly revenue value of zero.
- **Limited positive declarations:** Only 45 deals (5.34%) report a positive declared monthly revenue value.
- **High-value declarations are rare:** Only two deals (0.24%) report declared monthly revenue of at least 1,000,000.
- **Extreme value concentration:** One deal falls into the 10,000,000+ range, corresponding to the 50,000,000 declaration investigated in the previous analysis.

### Data Quality and Interpretation Notes

- Zero values represent recorded values, not verified evidence of zero actual business revenue.
- The currency and reporting basis of declared monthly revenue have not been independently verified.
- Declared monthly revenue should not be interpreted as realized revenue, GMV, or marketplace revenue.
- The distribution is highly concentrated at zero, making median and range-based analysis useful alongside averages.
- The small number of positive declarations limits the reliability of comparisons across revenue bands.

### Analytical Conclusion

The declared monthly revenue distribution is heavily concentrated at zero, with only a small proportion of closed deals reporting positive values. A small number of unusually high declarations account for the upper end of the distribution.

These results describe the recorded declarations and should not be treated as verified measures of seller financial performance.









