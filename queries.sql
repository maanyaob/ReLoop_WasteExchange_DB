-- ReLoop: backend queries
-- Run after schema.sql and sample_data.sql

USE ReLoopDB;

-- ============================================
-- Simple Queries
-- ============================================

-- Q1. Display all active listings with material name and seller company.
SELECT l.listing_id, c.company_name AS Seller, w.material_name,
       l.quantity_available, l.price_per_unit
FROM listings l
JOIN companies c ON l.seller_id = c.company_id
JOIN waste_materials w ON l.material_id = w.material_id
WHERE l.listing_status = 'Active';

-- Q2. Retrieve all waste materials classified as Non-Hazardous.
SELECT material_id, material_name, category, unit_of_measure
FROM waste_materials
WHERE hazard_class = 'Non-Hazardous';

-- Q3. Show all transactions that are currently In-Transit or Initiated.
SELECT txn_id, buyer_id, seller_id, total_amount, txn_status, txn_date
FROM transactions
WHERE txn_status IN ('In-Transit','Initiated');

-- Q4. List all companies that are not yet verified.
SELECT company_id, company_name, industry_type, city
FROM companies
WHERE verified_status != 'Verified';

-- Q5. Display all compliance records that are currently under review.
SELECT record_id, txn_id, cert_id, verified_by, verification_date
FROM compliance_records
WHERE compliance_status = 'Under Review';

-- ============================================
-- Subqueries (Simple and Correlated)
-- ============================================

-- Q1. Find the names of all companies that have placed at least one accepted bid.
SELECT company_name FROM companies
WHERE company_id IN (SELECT buyer_id FROM bids WHERE bid_status = 'Accepted');

-- Q2. Retrieve all listings for waste materials that have lab-verified chemical profiles.
SELECT listing_id, seller_id, material_id, quantity_available, price_per_unit
FROM listings
WHERE material_id IN (SELECT material_id FROM chemical_profiles WHERE lab_verified = TRUE);

-- Q3. List shipments handled by the highest-rated logistics provider.
SELECT shipment_id, txn_id, tracking_code, current_status
FROM shipment_tracking
WHERE provider_id = (SELECT provider_id FROM logistics_providers ORDER BY rating DESC LIMIT 1);
-- Note: Highest rating = LP-05, but no shipments use it. (returns an empty result on the sample data)

-- Q4. Find companies that have both sold and bought materials on the platform (correlated).
SELECT company_name FROM companies c
WHERE EXISTS (SELECT 1 FROM transactions t WHERE t.seller_id = c.company_id)
AND EXISTS (SELECT 1 FROM transactions t WHERE t.buyer_id = c.company_id);

-- Q5. Find all bids placed on listings for high-hazard materials.
SELECT bid_id, listing_id, buyer_id, bid_price_per_unit, bid_status
FROM bids
WHERE listing_id IN (
    SELECT l.listing_id FROM listings l
    JOIN waste_materials w ON l.material_id = w.material_id
    WHERE w.hazard_class = 'High'
);
-- Note: Only MAT-07 is High hazard, and its listing has no bids. (returns an empty result on the sample data)

-- ============================================
-- Join-Based Queries
-- ============================================

-- Q1. Display a full transaction summary with buyer name, seller name, and material name.
SELECT t.txn_id, b.company_name AS Buyer, s.company_name AS Seller,
       w.material_name, t.quantity_sold, t.total_amount, t.txn_status
FROM transactions t
JOIN companies b        ON t.buyer_id   = b.company_id
JOIN companies s        ON t.seller_id  = s.company_id
JOIN listings l         ON t.listing_id = l.listing_id
JOIN waste_materials w  ON l.material_id = w.material_id;

-- Q2. Show shipment details including logistics provider name and transaction status.
SELECT st.shipment_id, st.tracking_code, lp.provider_name, st.current_status,
       t.txn_status, st.pickup_date, st.delivery_date
FROM shipment_tracking st
JOIN logistics_providers lp ON st.provider_id = lp.provider_id
JOIN transactions t         ON st.txn_id = t.txn_id;

-- Q3. View all bids with the listing's material name and the bidding company name.
SELECT bi.bid_id, c.company_name AS Bidder, w.material_name,
       bi.bid_price_per_unit, bi.quantity_requested, bi.bid_status
FROM bids bi
JOIN companies c       ON bi.buyer_id   = c.company_id
JOIN listings l        ON bi.listing_id = l.listing_id
JOIN waste_materials w ON l.material_id = w.material_id;

-- Q4. Generate a compliance report showing transaction, certification name, and status.
SELECT cr.record_id, t.txn_id, b.company_name AS Buyer, s.company_name AS Seller,
       cert.cert_name, cr.compliance_status, cr.verification_date
FROM compliance_records cr
JOIN transactions t     ON cr.txn_id  = t.txn_id
JOIN certifications cert ON cr.cert_id = cert.cert_id
JOIN companies b ON t.buyer_id  = b.company_id
JOIN companies s ON t.seller_id = s.company_id;

-- ============================================
-- Grouping and Aggregate Queries
-- ============================================

-- Q1. Count the total number of listings grouped by their current status.
SELECT listing_status, COUNT(listing_id) AS Total_Listings
FROM listings
GROUP BY listing_status;

-- Q2. Calculate total revenue generated from all Delivered transactions.
SELECT SUM(total_amount) AS Total_Revenue_Delivered
FROM transactions
WHERE txn_status = 'Delivered';

-- Q3. Find the average rating received by each company on the platform.
SELECT c.company_name, ROUND(AVG(r.rating),2) AS Average_Rating,
       COUNT(r.review_id) AS Review_Count
FROM reviews r
JOIN companies c ON r.reviewee_id = c.company_id
GROUP BY c.company_name
ORDER BY Average_Rating DESC;

-- Q4. List waste material categories and total quantity listed across all active listings.
SELECT w.category, SUM(l.quantity_available) AS Total_Quantity_Listed
FROM listings l
JOIN waste_materials w ON l.material_id = w.material_id
WHERE l.listing_status = 'Active'
GROUP BY w.category
ORDER BY Total_Quantity_Listed DESC;

-- Q5. Count the number of bids received per listing, showing only listings with 2 or more bids.
SELECT listing_id, COUNT(bid_id) AS Total_Bids
FROM bids
GROUP BY listing_id
HAVING COUNT(bid_id) >= 2
ORDER BY Total_Bids DESC;
