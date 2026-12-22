-- ReLoop: Industrial Waste-to-Resource Exchange
-- Database schema (MySQL 8.0+)

CREATE DATABASE ReLoopDB;
USE ReLoopDB;

-- Companies
CREATE TABLE companies (
   company_id    VARCHAR(20) PRIMARY KEY,
   company_name  VARCHAR(150) NOT NULL,
   industry_type VARCHAR(100) NOT NULL,
   contact_email VARCHAR(100),
   contact_phone VARCHAR(15),
   city          VARCHAR(60),
   state         VARCHAR(60),
   country       VARCHAR(60) DEFAULT 'India',
   registration_no VARCHAR(50) UNIQUE,
   verified_status ENUM('Pending','Verified','Rejected') DEFAULT 'Pending'
);


-- WasteMaterials
CREATE TABLE waste_materials (
   material_id   VARCHAR(20) PRIMARY KEY,
   material_name VARCHAR(150) NOT NULL,
   category      VARCHAR(100),
   unit_of_measure VARCHAR(20),
   hazard_class  ENUM('Non-Hazardous','Low','Medium','High') DEFAULT 'Non-Hazardous',
   description   TEXT
);


-- ChemicalProfiles
CREATE TABLE chemical_profiles (
   profile_id      INT AUTO_INCREMENT PRIMARY KEY,
   material_id     VARCHAR(20),
   component_name  VARCHAR(100) NOT NULL,
   percentage      DECIMAL(5,2),
   safety_rating   ENUM('Safe','Caution','Hazardous'),
   lab_verified    BOOLEAN DEFAULT FALSE,
   FOREIGN KEY (material_id) REFERENCES waste_materials(material_id) ON DELETE CASCADE
);


-- Listings
CREATE TABLE listings (
   listing_id       VARCHAR(20) PRIMARY KEY,
   seller_id        VARCHAR(20),
   material_id      VARCHAR(20),
   quantity_available DECIMAL(12,2),
   price_per_unit   DECIMAL(10,2),
   listing_status   ENUM('Active','Closed','Expired') DEFAULT 'Active',
   date_listed      DATE DEFAULT (CURRENT_DATE),
   expiry_date      DATE,
   FOREIGN KEY (seller_id) REFERENCES companies(company_id) ON DELETE CASCADE,
   FOREIGN KEY (material_id) REFERENCES waste_materials(material_id) ON DELETE CASCADE
);


-- Bids
CREATE TABLE bids (
   bid_id            INT AUTO_INCREMENT PRIMARY KEY,
   listing_id        VARCHAR(20),
   buyer_id          VARCHAR(20),
   bid_price_per_unit DECIMAL(10,2),
   quantity_requested DECIMAL(12,2),
   bid_status        ENUM('Pending','Accepted','Rejected') DEFAULT 'Pending',
   bid_date          DATE DEFAULT (CURRENT_DATE),
   FOREIGN KEY (listing_id) REFERENCES listings(listing_id) ON DELETE CASCADE,
   FOREIGN KEY (buyer_id) REFERENCES companies(company_id) ON DELETE CASCADE
);


-- Transactions
CREATE TABLE transactions (
   txn_id       VARCHAR(20) PRIMARY KEY,
   listing_id   VARCHAR(20),
   buyer_id     VARCHAR(20),
   seller_id    VARCHAR(20),
   quantity_sold  DECIMAL(12,2),
   total_amount   DECIMAL(14,2),
   txn_status   ENUM('Initiated','In-Transit','Delivered','Cancelled') DEFAULT 'Initiated',
   txn_date     DATE DEFAULT (CURRENT_DATE),
   payment_mode ENUM('Bank Transfer','UPI','Credit','Cash') DEFAULT 'Bank Transfer',
   FOREIGN KEY (listing_id) REFERENCES listings(listing_id),
   FOREIGN KEY (buyer_id)  REFERENCES companies(company_id),
   FOREIGN KEY (seller_id) REFERENCES companies(company_id)
);


-- LogisticsProviders
CREATE TABLE logistics_providers (
   provider_id    VARCHAR(20) PRIMARY KEY,
   provider_name  VARCHAR(150) NOT NULL,
   license_no     VARCHAR(50) UNIQUE,
   specialization VARCHAR(100),
   contact_email  VARCHAR(100),
   rating         DECIMAL(3,2) DEFAULT 0.00
);


-- ShipmentTracking
CREATE TABLE shipment_tracking (
   shipment_id    INT AUTO_INCREMENT PRIMARY KEY,
   txn_id         VARCHAR(20),
   provider_id    VARCHAR(20),
   pickup_date    DATE,
   delivery_date  DATE,
   current_status ENUM('Scheduled','Picked Up','In Transit','Delivered','Delayed'),
   tracking_code  VARCHAR(50) UNIQUE,
   FOREIGN KEY (txn_id)      REFERENCES transactions(txn_id) ON DELETE CASCADE,
   FOREIGN KEY (provider_id) REFERENCES logistics_providers(provider_id) ON DELETE SET NULL
);


-- Certifications
CREATE TABLE certifications (
   cert_id          VARCHAR(20) PRIMARY KEY,
   cert_name        VARCHAR(150) NOT NULL,
   issuing_authority VARCHAR(150),
   validity_months  INT
);


-- ComplianceRecords
CREATE TABLE compliance_records (
   record_id          INT AUTO_INCREMENT PRIMARY KEY,
   txn_id             VARCHAR(20),
   cert_id            VARCHAR(20),
   verified_by        VARCHAR(100),
   verification_date  DATE,
   compliance_status  ENUM('Compliant','Non-Compliant','Under Review') DEFAULT 'Under Review',
   FOREIGN KEY (txn_id)  REFERENCES transactions(txn_id) ON DELETE CASCADE,
   FOREIGN KEY (cert_id) REFERENCES certifications(cert_id)
);


-- Reviews
CREATE TABLE reviews (
   review_id    INT AUTO_INCREMENT PRIMARY KEY,
   reviewer_id  VARCHAR(20),
   reviewee_id  VARCHAR(20),
   rating       INT CHECK (rating BETWEEN 1 AND 5),
   comment      TEXT,
   review_date  DATE DEFAULT (CURRENT_DATE),
   FOREIGN KEY (reviewer_id) REFERENCES companies(company_id) ON DELETE CASCADE,
   FOREIGN KEY (reviewee_id) REFERENCES companies(company_id) ON DELETE CASCADE
);
