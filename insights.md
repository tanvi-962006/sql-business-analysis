# Insights from Each Query

Writing down what I found from each query so it's all in one place.

---

### 1. Revenue by Country

USA made $523 in total, which is way ahead of everyone else. Canada is second at $303, then France at $195. After the top 5 countries, most others sit around $37-45 each. So the top 5 (USA, Canada, France, Brazil, Germany) basically carry the store's revenue.

---

### 2. Top 5 Best-Selling Tracks

| Track | Units Sold |
|---|---|
| Dazed and Confused | 5 |
| The Trooper | 5 |
| The Number Of The Beast | 4 |
| Sure Know Something | 4 |
| Hallowed Be Thy Name | 4 |

All classic rock/metal tracks. But even the top sellers only moved 4-5 units, so sales are spread across a huge catalog rather than concentrated on a few hits.

---

### 3. Monthly Sales Trend

Nothing too exciting here. Sales bounce around $37-45 per month without any obvious seasonal pattern. No holiday spike, no summer dip. Just pretty steady throughout.

---

### 4. Customer Spending Rankings

Helena Holy came out on top at $49.62, then Richard Cunningham at $47.62 and Luis Rojas at $46.62. The gap between highest and lowest spender is actually not that big, the lowest is around $36. So no one is spending a crazy amount.

---

### 5. Running Sales Total

This was more of a practice exercise for SUM() OVER(). The running total climbs steadily which makes sense given the flat monthly trend. Total across all years comes to about $2,328.

---

### 6. Customer Segmentation

Split customers into High (>$40), Medium ($20-40), and Low (<$20).

- High: 13 customers
- Medium: 46 customers
- Low: 0 customers

No one falls into Low which is good, every customer spent at least $36. But most people are bunched up in Medium, so there's no big "whale" segment to go after with premium stuff.

---

### 7. Top Genre by Country

Rock wins in 23 out of 24 countries. The only exception is Sweden where Latin music leads with 12 sales. Argentina had a tie between Rock and Alternative & Punk at 9 each.

Pretty one-dimensional honestly. If I was running this store I'd probably look into promoting other genres more.

---

### 8. Employee Performance

| Employee | Sales Count | Revenue |
|---|---|---|
| Jane Peacock | 146 | $833.04 |
| Margaret Park | 140 | $775.40 |
| Steve Johnson | 126 | $720.16 |

There are only 3 support reps. Jane handles the most and brings in the most money but the gap between them isn't huge. Jane does about 16% more sales than Steve.

---

### 9. Year-over-Year Revenue

| Year | Revenue | Growth |
|---|---|---|
| 2021 | $449.46 | - |
| 2022 | $481.45 | +7.12% |
| 2023 | $469.58 | -2.47% |
| 2024 | $477.53 | +1.69% |
| 2025 | $450.58 | -5.64% |

Basically flat with small ups and downs. 2022 was the best year at +7% but it didn't hold. 2025 dropped almost 6% from 2024. No real growth trajectory here, the business needs a push (new customers, better marketing, pricing changes, something).

---

### 10. Inactive Customers

29 customers haven't bought anything in 6+ months. That's about half the customer base which is not great. Some of them haven't purchased since mid-2024 (Puja Srivastava last bought in May 2024, Niklas Schroder in June 2024).

This is probably the most useful finding. A simple re-engagement email or a discount for these 29 people could bring some of them back.
