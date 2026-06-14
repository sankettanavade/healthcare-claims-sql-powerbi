-- HEALTHCARE CLAIMS ANALYTICS
-- Author  : Sanket Tanavade
-- Tool    : PostgreSQL
-- Dataset : Fictional US Health Insurance Claims
-- Purpose : Portfolio Project — SQL + Power BI

CREATE DATABASE HealthcareClaims;

DROP TABLE IF EXISTS claims;
DROP TABLE IF EXISTS providers;
DROP TABLE IF EXISTS patients;

CREATE TABLE patients (
    patient_id      SERIAL PRIMARY KEY,
    name            VARCHAR(100),
    age             INT,
    gender          VARCHAR(10),
    city            VARCHAR(50),
    state           VARCHAR(50),
    insurance_plan  VARCHAR(50)  
);

CREATE TABLE providers (
    provider_id     SERIAL PRIMARY KEY,
    provider_name   VARCHAR(100),
    specialty       VARCHAR(100),
    city            VARCHAR(50),
    state           VARCHAR(50)
);

CREATE TABLE claims (
    claim_id        SERIAL PRIMARY KEY,
    patient_id      INT REFERENCES patients(patient_id),
    provider_id     INT REFERENCES providers(provider_id),
    diagnosis_code  VARCHAR(20),   -- ICD-10 code
    claim_date      DATE,
    claim_amount    NUMERIC(10,2),
    approved_amount NUMERIC(10,2),
    claim_status    VARCHAR(20),  
    days_to_settle  INT          
);

SELECT * FROM patients;
SELECT * FROM providers;
SELECT * FROM claims;


INSERT INTO patients (name, age, gender, city, state, insurance_plan) VALUES
('Aisha Patel',       34, 'Female', 'Chicago',      'Illinois',    'Gold'),
('James Walker',      52, 'Male',   'Houston',       'Texas',       'Silver'),
('Maria Gonzalez',    45, 'Female', 'Los Angeles',   'California',  'Bronze'),
('David Kim',         61, 'Male',   'New York',      'New York',    'Gold'),
('Priya Sharma',      29, 'Female', 'Phoenix',       'Arizona',     'Silver'),
('Robert Thompson',   47, 'Male',   'Philadelphia',  'Pennsylvania','Bronze'),
('Linda Chen',        55, 'Female', 'San Antonio',   'Texas',       'Gold'),
('Carlos Rivera',     38, 'Male',   'San Diego',     'California',  'Silver'),
('Emily Johnson',     43, 'Female', 'Dallas',        'Texas',       'Bronze'),
('Michael Brown',     67, 'Male',   'Jacksonville',  'Florida',     'Gold'),
('Fatima Noor',       31, 'Female', 'Austin',        'Texas',       'Silver'),
('Kevin OBrien',    58, 'Male',   'Columbus',      'Ohio',        'Bronze'),
('Sara Ahmed',        49, 'Female', 'Charlotte',     'N. Carolina', 'Gold'),
('Daniel Park',       36, 'Male',   'Indianapolis',  'Indiana',     'Silver'),
('Nancy White',       62, 'Female', 'Seattle',       'Washington',  'Bronze'),
('Thomas Harris',     44, 'Male',   'Denver',        'Colorado',    'Gold'),
('Anita Desai',       39, 'Female', 'Nashville',     'Tennessee',   'Silver'),
('William Clark',     71, 'Male',   'Baltimore',     'Maryland',    'Bronze'),
('Rachel Green',      27, 'Female', 'Louisville',    'Kentucky',    'Gold'),
('Samuel Martinez',   53, 'Male',   'Portland',      'Oregon',      'Silver');

INSERT INTO providers (provider_name, specialty, city, state) VALUES
('Dr. Angela Brooks',    'Cardiology',          'Chicago',     'Illinois'),
('Dr. Nathan Scott',     'Orthopedics',         'Houston',     'Texas'),
('Dr. Meena Pillai',     'General Practice',    'Los Angeles', 'California'),
('Dr. James Ford',       'Neurology',           'New York',    'New York'),
('Dr. Susan Lee',        'Oncology',            'Phoenix',     'Arizona'),
('Dr. Carlos Diaz',      'Endocrinology',       'Dallas',      'Texas'),
('Dr. Patricia Moore',   'Dermatology',         'Seattle',     'Washington'),
('Dr. Raj Patel',        'Cardiology',          'Austin',      'Texas'),
('Dr. Linda Evans',      'General Practice',    'Denver',      'Colorado'),
('Dr. Kevin Stone',      'Orthopedics',         'Nashville',   'Tennessee');

INSERT INTO claims (patient_id, provider_id, diagnosis_code, claim_date, claim_amount, approved_amount, claim_status, days_to_settle) VALUES
(1,  1,  'I10',    '2023-01-15', 1200.00,  1000.00,  'Approved', 12),
(2,  2,  'M54.5',  '2023-01-22', 3500.00,  3000.00,  'Approved', 18),
(3,  3,  'J06.9',  '2023-02-05', 450.00,   400.00,   'Approved', 7),
(4,  4,  'G43.9',  '2023-02-14', 2200.00,  0.00,     'Denied',   5),
(5,  5,  'C34.1',  '2023-02-28', 8500.00,  7500.00,  'Approved', 30),
(6,  6,  'E11.9',  '2023-03-10', 950.00,   850.00,   'Approved', 10),
(7,  1,  'I25.10', '2023-03-18', 5200.00,  4800.00,  'Approved', 22),
(8,  7,  'L30.9',  '2023-03-25', 300.00,   0.00,     'Denied',   4),
(9,  8,  'I10',    '2023-04-02', 1100.00,  950.00,   'Approved', 14),
(10, 3,  'J18.9',  '2023-04-11', 2800.00,  2500.00,  'Approved', 20),
(11, 9,  'K21.0',  '2023-04-20', 600.00,   550.00,   'Approved', 9),
(12, 2,  'M17.11', '2023-05-03', 4200.00,  0.00,     'Pending',  0),
(13, 4,  'G35',    '2023-05-15', 6700.00,  6000.00,  'Approved', 28),
(14, 5,  'C50.911','2023-05-22', 9200.00,  8500.00,  'Approved', 35),
(15, 6,  'E11.9',  '2023-06-01', 870.00,   800.00,   'Approved', 11),
(16, 10, 'M54.5',  '2023-06-14', 3100.00,  2800.00,  'Approved', 16),
(17, 1,  'I10',    '2023-06-25', 1350.00,  1200.00,  'Approved', 13),
(18, 7,  'L40.0',  '2023-07-04', 520.00,   0.00,     'Denied',   3),
(19, 8,  'I48.91', '2023-07-13', 4800.00,  4200.00,  'Approved', 25),
(20, 9,  'K57.30', '2023-07-22', 1900.00,  1700.00,  'Approved', 17),
(1,  2,  'M54.5',  '2023-08-01', 2600.00,  2300.00,  'Approved', 19),
(3,  3,  'J06.9',  '2023-08-10', 480.00,   420.00,   'Approved', 8),
(5,  5,  'C34.1',  '2023-08-19', 9100.00,  8200.00,  'Approved', 32),
(7,  1,  'I25.10', '2023-08-28', 5500.00,  0.00,     'Pending',  0),
(9,  8,  'I10',    '2023-09-06', 1250.00,  1100.00,  'Approved', 15),
(11, 9,  'K21.0',  '2023-09-15', 630.00,   580.00,   'Approved', 10),
(13, 4,  'G35',    '2023-09-24', 7200.00,  6500.00,  'Approved', 29),
(15, 6,  'E11.9',  '2023-10-03', 910.00,   830.00,   'Approved', 12),
(17, 1,  'I10',    '2023-10-12', 1400.00,  1250.00,  'Approved', 14),
(19, 8,  'I48.91', '2023-10-21', 5100.00,  4600.00,  'Approved', 26),
(2,  10, 'M17.11', '2023-11-01', 4400.00,  3900.00,  'Approved', 21),
(4,  4,  'G43.9',  '2023-11-10', 2400.00,  0.00,     'Denied',   6),
(6,  6,  'E11.9',  '2023-11-19', 990.00,   900.00,   'Approved', 11),
(8,  7,  'L30.9',  '2023-11-28', 320.00,   290.00,   'Approved', 9),
(10, 3,  'J18.9',  '2023-12-07', 3000.00,  2700.00,  'Approved', 22),
(12, 2,  'M17.11', '2023-12-16', 4600.00,  4100.00,  'Approved', 20),
(14, 5,  'C50.911','2023-12-25', 9500.00,  8800.00,  'Approved', 36),
(16, 10, 'M54.5',  '2024-01-03', 3300.00,  3000.00,  'Approved', 17),
(18, 7,  'L40.0',  '2024-01-12', 540.00,   490.00,   'Approved', 10),
(20, 9,  'K57.30', '2024-01-21', 2100.00,  1900.00,  'Approved', 18);



-- 1. REVENUE SUMMARY: Total claims, billed, approved and denial rate
SELECT
    COUNT(claim_id) AS total_claims,
    SUM(claim_amount) AS total_billed,
    SUM(approved_amount) AS total_approved,
    ROUND(SUM(claim_amount - approved_amount) / SUM(claim_amount) * 100, 2) AS denial_pct
FROM claims;

-- 2. CLAIMS STATUS BREAKDOWN
SELECT
    claim_status,
    COUNT(*) AS claim_count,
    SUM(claim_amount) AS total_billed,
    SUM(approved_amount) AS total_approved
FROM claims
GROUP BY claim_status
ORDER BY claim_count DESC;

-- 3. MONTHLY REVENUE TREND
SELECT
    TO_CHAR(claim_date, 'YYYY-MM') AS month,
    COUNT(claim_id) AS claims_count,
    SUM(claim_amount) AS total_billed,
    SUM(approved_amount) AS total_approved
FROM claims
GROUP BY month
ORDER BY month;

-- 4. TOP DIAGNOSED CONDITIONS BY COST
SELECT
    diagnosis_code,
    COUNT(*) AS claim_count,
    SUM(claim_amount) AS total_billed,
    SUM(approved_amount) AS total_approved
FROM claims
GROUP BY diagnosis_code
ORDER BY total_billed DESC
LIMIT 5;

-- 5. APPROVAL RATE BY INSURANCE PLAN
SELECT
    p.insurance_plan,
    COUNT(c.claim_id) AS total_claims,
    SUM(c.claim_amount) AS total_billed,
    SUM(c.approved_amount) AS total_approved,
    ROUND(SUM(c.approved_amount) / NULLIF(SUM(c.claim_amount),0) * 100, 2) AS approval_rate_pct
FROM claims c
JOIN patients p ON c.patient_id = p.patient_id
GROUP BY p.insurance_plan
ORDER BY total_billed DESC;

-- 6. PROVIDER PERFORMANCE SCORECARD
SELECT
    pr.provider_name,
    pr.specialty,
    COUNT(c.claim_id) AS total_claims,
    ROUND(AVG(c.claim_amount), 2) AS avg_claim_amount,
    ROUND(AVG(c.approved_amount), 2) AS avg_approved,
    ROUND(AVG(c.days_to_settle), 1) AS avg_days_to_settle
FROM claims c
JOIN providers pr ON c.provider_id = pr.provider_id
GROUP BY pr.provider_name, pr.specialty
ORDER BY total_claims DESC;

-- 7. CLAIMS BY PATIENT AGE GROUP
SELECT
    CASE
        WHEN age < 35 THEN 'Under 35'
        WHEN age BETWEEN 35 AND 50 THEN '35–50'
        WHEN age BETWEEN 51 AND 65 THEN '51–65'
        ELSE 'Over 65'
    END AS age_group,
    COUNT(c.claim_id) AS total_claims,
    SUM(c.claim_amount) AS total_billed,
    ROUND(AVG(c.claim_amount), 2) AS avg_claim
FROM claims c
JOIN patients p ON c.patient_id = p.patient_id
GROUP BY age_group
ORDER BY total_billed DESC;


-- 8. DENIED CLAIMS DETAIL
SELECT
    p.name AS patient_name,
    p.insurance_plan,
    c.diagnosis_code,
    c.claim_amount,
    pr.provider_name,
    pr.specialty,
    c.claim_date
FROM claims c
JOIN patients p  ON c.patient_id  = p.patient_id
JOIN providers pr ON c.provider_id = pr.provider_id
WHERE c.claim_status = 'Denied'
ORDER BY c.claim_amount DESC;

-- 9. HIGH VALUE vs STANDARD CLAIM CLASSIFICATION (CTE)
WITH avg_claim AS (
    SELECT AVG(claim_amount) AS avg_val FROM claims
)
SELECT
    c.claim_id,
    p.name AS patient,
    c.claim_amount,
    c.claim_status,
    CASE WHEN c.claim_amount > avg_val THEN 'High Value' ELSE 'Standard' END AS claim_tier
FROM claims c
JOIN patients p ON c.patient_id = p.patient_id
CROSS JOIN avg_claim
ORDER BY c.claim_amount DESC;

-- 10. PATIENTS WITH ZERO DENIED CLAIMS (Subquery)
SELECT p.name, p.insurance_plan
FROM patients p
WHERE p.patient_id NOT IN (
    SELECT patient_id FROM claims WHERE claim_status = 'Denied'
)
AND p.patient_id IN (
    SELECT patient_id FROM claims
);