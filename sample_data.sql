-- ReLoop: sample data
-- Run after schema.sql

USE ReLoopDB;

-- 1. Inserting Companies
INSERT INTO companies VALUES
('CO-01','Bharat Textiles Ltd','Textile','bt@email.com','9800001111','Surat','Gujarat','India','REGT001','Verified'),
('CO-02','Vriddhi Furniture Co','Furniture','vf@email.com','9800002222','Pune','Maharashtra','India','REGT002','Verified'),
('CO-03','SteelCraft Industries','Steel','sc@email.com','9800003333','Jamshedpur','Jharkhand','India','REGT003','Verified'),
('CO-04','BuildRight Infra','Construction','br@email.com','9800004444','Hyderabad','Telangana','India','REGT004','Verified'),
('CO-05','GreenFuel Pvt Ltd','Biofuel','gf@email.com','9800005555','Nagpur','Maharashtra','India','REGT005','Verified'),
('CO-06','FoodFirst Processing','Food Processing','fp@email.com','9800006666','Chennai','Tamil Nadu','India','REGT006','Verified'),
('CO-07','AutoParts Mfg Ltd','Automotive','am@email.com','9800007777','Gurgaon','Haryana','India','REGT007','Verified'),
('CO-08','EcoPackaging Ltd','Packaging','ep@email.com','9800008888','Ahmedabad','Gujarat','India','REGT008','Verified'),
('CO-09','Chemex Labs','Chemical','cx@email.com','9800009999','Vadodara','Gujarat','India','REGT009','Pending'),
('CO-10','Sunrise Ceramics','Ceramics','sr@email.com','9800010000','Morbi','Gujarat','India','REGT010','Verified');

-- 2. Inserting Waste Materials
INSERT INTO waste_materials VALUES
('MAT-01','Textile Scraps','Textile By-product','KG','Non-Hazardous','Cotton and polyester offcuts from garment manufacturing'),
('MAT-02','Foundry Slag','Metallurgical Waste','MT','Low','Solidified slag from steel smelting operations'),
('MAT-03','Used Cooking Oil','Food Processing Waste','Litres','Non-Hazardous','Spent cooking oil from industrial kitchens'),
('MAT-04','Plastic Shavings','Polymer Waste','KG','Low','Shavings and trim waste from plastic injection moulding'),
('MAT-05','Fly Ash','Coal Combustion Residue','MT','Medium','Ash residue from thermal power plant operations'),
('MAT-06','Cardboard Offcuts','Paper Waste','KG','Non-Hazardous','Trimmed cardboard sheets from packaging lines'),
('MAT-07','Solvent Sludge','Chemical Waste','KG','High','Residual solvent sludge from paint manufacturing'),
('MAT-08','Aluminium Dross','Metallurgical By-product','KG','Medium','Surface dross from aluminium smelting'),
('MAT-09','Spent Grains','Brewing Waste','KG','Non-Hazardous','Spent barley grains from beer and malt production'),
('MAT-10','Rubber Crumb','Automotive Waste','KG','Low','Ground crumb rubber from end-of-life tyres');

-- 3. Inserting Chemical Profiles
INSERT INTO chemical_profiles (material_id, component_name, percentage, safety_rating, lab_verified) VALUES
('MAT-01','Cotton Fiber',65.00,'Safe',TRUE),
('MAT-01','Polyester',35.00,'Safe',TRUE),
('MAT-02','Calcium Silicate',48.00,'Safe',TRUE),
('MAT-02','Iron Oxide',22.00,'Caution',TRUE),
('MAT-03','Triglycerides',90.00,'Safe',TRUE),
('MAT-04','Polypropylene',70.00,'Caution',FALSE),
('MAT-05','Silicon Dioxide',58.00,'Caution',TRUE),
('MAT-07','Toluene',40.00,'Hazardous',TRUE),
('MAT-08','Aluminium Oxide',75.00,'Caution',TRUE),
('MAT-09','Protein',25.00,'Safe',TRUE);

-- 4. Inserting Listings
INSERT INTO listings VALUES
('LST-01','CO-01','MAT-01',5000.00,12.50,'Active','2025-01-10','2025-07-10'),
('LST-02','CO-03','MAT-02',200.00,850.00,'Active','2025-01-15','2025-06-15'),
('LST-03','CO-06','MAT-03',10000.00,35.00,'Closed','2025-02-01','2025-05-01'),
('LST-04','CO-07','MAT-04',3000.00,18.00,'Active','2025-02-10','2025-08-10'),
('LST-05','CO-03','MAT-05',500.00,420.00,'Active','2025-03-01','2025-09-01'),
('LST-06','CO-08','MAT-06',8000.00,8.00,'Active','2025-03-05','2025-06-05'),
('LST-07','CO-09','MAT-07',600.00,220.00,'Expired','2025-01-20','2025-04-20'),
('LST-08','CO-10','MAT-08',1500.00,95.00,'Active','2025-04-01','2025-10-01'),
('LST-09','CO-06','MAT-09',4000.00,5.50,'Active','2025-04-05','2025-07-05'),
('LST-10','CO-07','MAT-10',2500.00,42.00,'Active','2025-04-10','2025-10-10');

-- 5. Inserting Bids
INSERT INTO bids (listing_id, buyer_id, bid_price_per_unit, quantity_requested, bid_status, bid_date) VALUES
('LST-01','CO-02',11.00,2000.00,'Accepted','2025-01-12'),
('LST-02','CO-04',820.00,100.00,'Accepted','2025-01-17'),
('LST-03','CO-05',34.00,8000.00,'Accepted','2025-02-03'),
('LST-04','CO-08',17.50,1500.00,'Pending','2025-02-12'),
('LST-05','CO-04',400.00,200.00,'Pending','2025-03-03'),
('LST-06','CO-02',7.50,5000.00,'Rejected','2025-03-07'),
('LST-08','CO-03',90.00,800.00,'Accepted','2025-04-02'),
('LST-09','CO-07',5.00,3000.00,'Pending','2025-04-06'),
('LST-10','CO-04',40.00,1000.00,'Accepted','2025-04-11'),
('LST-01','CO-08',12.00,1000.00,'Rejected','2025-01-14');

-- 6. Inserting Transactions
INSERT INTO transactions VALUES
('TXN-001','LST-01','CO-02','CO-01',2000.00,24200.00,'Delivered','2025-01-20','Bank Transfer'),
('TXN-002','LST-02','CO-04','CO-03',100.00,84000.00,'Delivered','2025-01-25','Bank Transfer'),
('TXN-003','LST-03','CO-05','CO-06',8000.00,277600.00,'Delivered','2025-02-10','UPI'),
('TXN-004','LST-08','CO-03','CO-10',800.00,74400.00,'In-Transit','2025-04-05','Bank Transfer'),
('TXN-005','LST-10','CO-04','CO-07',1000.00,41000.00,'Initiated','2025-04-12','Credit');

-- 7. Inserting Logistics Providers
INSERT INTO logistics_providers VALUES
('LP-01','SafeMove Logistics','LIC-2024-001','Hazardous Goods','sm@log.com',4.80),
('LP-02','IndiaCargoNet','LIC-2024-002','Bulk Dry Material','icn@log.com',4.60),
('LP-03','LiquidTrans Pvt','LIC-2024-003','Liquid & Chemical','lt@log.com',4.40),
('LP-04','GreenRoute Express','LIC-2024-004','General Industrial','gr@log.com',4.70),
('LP-05','EcoFreight Co','LIC-2024-005','Recycled Material','ef@log.com',4.90);

-- 8. Inserting Shipment Tracking
INSERT INTO shipment_tracking (txn_id, provider_id, pickup_date, delivery_date, current_status, tracking_code) VALUES
('TXN-001','LP-04','2025-01-21','2025-01-24','Delivered','TRK-20250001'),
('TXN-002','LP-02','2025-01-26','2025-01-30','Delivered','TRK-20250002'),
('TXN-003','LP-03','2025-02-11','2025-02-15','Delivered','TRK-20250003'),
('TXN-004','LP-01','2025-04-06',NULL,'In Transit','TRK-20250004'),
('TXN-005','LP-04','2025-04-13',NULL,'Scheduled','TRK-20250005');

-- 9. Inserting Certifications
INSERT INTO certifications VALUES
('CERT-01','CPCB Hazardous Waste Disposal Certificate','CPCB India',12),
('CERT-02','ISO 14001 Environmental Management','Bureau Veritas',36),
('CERT-03','FSSAI Compliance for Food Waste','FSSAI',12),
('CERT-04','BIS Material Safety Standard','BIS India',24),
('CERT-05','GreenCert Industrial Reuse','Green Certification Board',18);

-- 10. Inserting Compliance Records
INSERT INTO compliance_records (txn_id, cert_id, verified_by, verification_date, compliance_status) VALUES
('TXN-001','CERT-05','Rajesh Mehta','2025-01-20','Compliant'),
('TXN-002','CERT-02','Priya Nair','2025-01-25','Compliant'),
('TXN-003','CERT-03','Suresh Pillai','2025-02-10','Compliant'),
('TXN-004','CERT-01','Anjali Rao','2025-04-05','Under Review'),
('TXN-005','CERT-04','Kiran Desai','2025-04-12','Under Review');

-- 11. Inserting Reviews
INSERT INTO reviews (reviewer_id, reviewee_id, rating, comment, review_date) VALUES
('CO-02','CO-01',5,'Excellent quality textile scraps, well-sorted and packed.','2025-01-26'),
('CO-04','CO-03',4,'Good material but slight inconsistency in slag composition.','2025-02-01'),
('CO-05','CO-06',5,'Cooking oil was clean and ready for transesterification.','2025-02-17'),
('CO-01','CO-02',4,'Prompt payment and clear communication.','2025-01-27'),
('CO-03','CO-04',3,'Delivery address issue caused minor delay.','2025-02-05'),
('CO-06','CO-05',5,'Professional buyer, will list again.','2025-02-18'),
('CO-10','CO-03',4,'Reasonable pricing for aluminium dross.','2025-04-08'),
('CO-07','CO-04',5,'Great transaction process end to end.','2025-04-14'),
('CO-04','CO-10',4,'Material met lab-verified specifications.','2025-04-09');
