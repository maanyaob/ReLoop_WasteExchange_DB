#  ReLoop: Industrial Waste-to-Resource Exchange

A relational database (MySQL) for a digital marketplace where factories can sell their industrial by-products to other factories that can use them as raw material. For example, textile scraps can become furniture stuffing, foundry slag can become construction aggregate, and used cooking oil can become biofuel.

> DBMS course project, MBA Tech (Computer Engineering), SVKM's NMIMS Mukesh Patel School of Technology Management & Engineering, Mumbai (2025–26)

---

##  The problem

Many industrial "waste" materials still have value as inputs for other industries, but there's no coordinated way to connect the factories producing them with the factories that need them. That leads to:

- **Verification gap:** buyers can't easily check a material's chemical composition or safety class
- **Logistics opacity:** moving industrial or hazardous material between companies is poorly coordinated
- **Pricing inefficiency:** sellers underprice their surplus and buyers overpay for new raw material
- **Compliance burden:** proof of responsible disposal is kept manually and is hard to audit

ReLoop is the database backbone for a platform that solves this: listings, bidding, transactions, shipment tracking, compliance records and reviews, all in one place and fully traceable.

---

##  Database design

**11 tables:** 7 strong entities and 4 weak entities

| Table | Purpose |
|---|---|
| `companies` | Platform users. A company can act as both a buyer and a seller |
| `waste_materials` | Catalogue of material types, with hazard class |
| `chemical_profiles` | Component-level composition and safety rating of each material |
| `listings` | Materials put up for sale (quantity, price, status, expiry) |
| `bids` | Offers placed by buyers on listings |
| `transactions` | Completed deals between buyer and seller |
| `logistics_providers` | Transport partners and their specialisations |
| `shipment_tracking` | Pickup, delivery and status of each shipment |
| `certifications` | Regulatory certificates (CPCB, ISO 14001, FSSAI, etc.) |
| `compliance_records` | Links transactions to the certifications they were verified against |
| `reviews` | Company-to-company ratings and feedback |

**Design highlights**
- Primary and foreign keys enforce referential integrity across the whole trade lifecycle
- `ENUM` types for statuses (listing, bid, transaction, shipment, compliance)
- `CHECK` constraint on review ratings (1–5)
- `ON DELETE CASCADE` / `SET NULL` rules chosen per relationship
- Materials and their chemical profiles are kept in separate tables, so composition data isn't duplicated

### ER diagram
![ER Diagram](docs/er-diagram.png)

### Relational schema
![Relational Schema](docs/relational-schema.jpeg)

---

##  Queries

[`queries.sql`](queries.sql) contains 19 queries in four groups:

| Type | Examples |
|---|---|
| **Simple queries** | Active listings with seller and material; unverified companies; compliance records under review |
| **Subqueries** (simple and correlated) | Companies with accepted bids; companies that have both bought *and* sold (`EXISTS`); bids on high-hazard materials |
| **Joins** | Full transaction summary (buyer, seller, material); shipment details with provider; compliance report |
| **Grouping and aggregates** | Listings by status; revenue from delivered transactions; average rating per company; listings with 2+ bids (`HAVING`) |

**Example: average rating received by each company**
```sql
SELECT c.company_name, ROUND(AVG(r.rating),2) AS Average_Rating,
       COUNT(r.review_id) AS Review_Count
FROM reviews r
JOIN companies c ON r.reviewee_id = c.company_id
GROUP BY c.company_name
ORDER BY Average_Rating DESC;
```
![Average rating output](docs/query-outputs/aggregate-q3.png)

Screenshots of the other query outputs are in [`docs/query-outputs/`](docs/query-outputs/).

---

## How to run

Requires **MySQL 8.0+**.

```bash
mysql -u root -p < schema.sql
mysql -u root -p < sample_data.sql
mysql -u root -p < queries.sql
```

Or open the three files in MySQL Workbench and run them in that order.

---

##  Future scope

- **AI-powered material matching:** recommend buyers for new listings based on past transactions, industry and location
- **IoT integration:** sensors at factory waste streams update quantities and composition automatically
- **Blockchain audit trail:** tamper-proof compliance records for regulators and auditors
- **Dynamic pricing:** suggest listing prices from bid history and demand trends
- **REST API and ERP integration:** connect to enterprise systems such as SAP and Oracle

---

##  Team

- Maanya Oberoi(N144)
- Aiyana Agrawal(N143)
- Manvi Segan(N146)
