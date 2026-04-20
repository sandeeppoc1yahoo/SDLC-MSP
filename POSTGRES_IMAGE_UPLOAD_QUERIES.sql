-- PostgreSQL MCP Query: Image Upload Analytics by User
-- Purpose: Count images uploaded by users with 3-month trend analysis
-- Database: Claims Image Processing System
-- Date: April 20, 2026

-- ============================================================
-- QUERY 1: User Upload Counts (Current Statistics)
-- ============================================================

SELECT 
  u.user_id,
  u.email,
  u.full_name,
  u.user_type,
  COUNT(DISTINCT d.id) as total_images_uploaded,
  COUNT(DISTINCT CASE WHEN d.verification_status = 'VALID' THEN d.id END) as valid_images,
  COUNT(DISTINCT CASE WHEN d.verification_status = 'INVALID' THEN d.id END) as invalid_images,
  COUNT(DISTINCT CASE WHEN d.verification_status = 'PENDING' THEN d.id END) as pending_images,
  ROUND(AVG(fm.fraud_score), 2) as avg_fraud_score,
  MAX(d.upload_timestamp) as last_upload_date,
  SUM(d.file_size_bytes) / 1024 / 1024 as total_storage_mb
FROM users u
LEFT JOIN documents d ON u.user_id = d.uploaded_by_user_id
LEFT JOIN fraud_metrics fm ON d.id = fm.document_id
WHERE u.user_type IN ('CUSTOMER', 'AGENT')
GROUP BY u.user_id, u.email, u.full_name, u.user_type
ORDER BY total_images_uploaded DESC
LIMIT 50;


-- ============================================================
-- QUERY 2: Daily Upload Trend (Last 90 Days)
-- ============================================================

SELECT 
  DATE(d.upload_timestamp) as upload_date,
  COUNT(DISTINCT d.id) as images_count,
  COUNT(DISTINCT d.claim_id) as claims_count,
  COUNT(DISTINCT d.uploaded_by_user_id) as unique_users,
  ROUND(AVG(fm.fraud_score), 2) as avg_fraud_score,
  COUNT(DISTINCT CASE WHEN d.verification_status = 'VALID' THEN d.id END) as valid_count,
  COUNT(DISTINCT CASE WHEN d.verification_status = 'INVALID' THEN d.id END) as invalid_count
FROM documents d
LEFT JOIN fraud_metrics fm ON d.id = fm.document_id
WHERE d.upload_timestamp >= NOW() - INTERVAL '90 days'
GROUP BY DATE(d.upload_timestamp)
ORDER BY upload_date DESC;


-- ============================================================
-- QUERY 3: Monthly Analytics (Last 3 Months)
-- ============================================================

SELECT 
  DATE_TRUNC('month', d.upload_timestamp)::DATE as month,
  COUNT(DISTINCT d.id) as total_images,
  COUNT(DISTINCT d.uploaded_by_user_id) as total_users,
  COUNT(DISTINCT d.claim_id) as total_claims,
  
  -- Valid/Invalid breakdown
  COUNT(DISTINCT CASE WHEN d.verification_status = 'VALID' THEN d.id END) as valid_images,
  COUNT(DISTINCT CASE WHEN d.verification_status = 'INVALID' THEN d.id END) as invalid_images,
  ROUND(
    COUNT(DISTINCT CASE WHEN d.verification_status = 'VALID' THEN d.id END)::NUMERIC / 
    COUNT(DISTINCT d.id) * 100, 
    2
  ) as valid_percentage,
  
  -- Fraud metrics
  ROUND(AVG(fm.fraud_score), 2) as avg_fraud_score,
  COUNT(DISTINCT CASE WHEN fm.fraud_score > 70 THEN d.id END) as high_fraud_count,
  
  -- Storage
  SUM(d.file_size_bytes) / 1024 / 1024 as storage_mb,
  
  -- Processing time
  ROUND(AVG(EXTRACT(EPOCH FROM (pm.total_duration_ms / 1000.0))), 2) as avg_processing_seconds,
  
  -- Document types
  COUNT(DISTINCT CASE WHEN d.document_type = 'MEDICAL_RECEIPT' THEN d.id END) as medical_receipt_count,
  COUNT(DISTINCT CASE WHEN d.document_type = 'HOSPITAL_BILL' THEN d.id END) as hospital_bill_count,
  COUNT(DISTINCT CASE WHEN d.document_type = 'LAB_REPORT' THEN d.id END) as lab_report_count,
  COUNT(DISTINCT CASE WHEN d.document_type = 'PRESCRIPTION' THEN d.id END) as prescription_count
  
FROM documents d
LEFT JOIN fraud_metrics fm ON d.id = fm.document_id
LEFT JOIN image_processing_metrics pm ON d.id = pm.document_id
WHERE d.upload_timestamp >= NOW() - INTERVAL '3 months'
GROUP BY DATE_TRUNC('month', d.upload_timestamp)
ORDER BY month DESC;


-- ============================================================
-- QUERY 4: Top Users by Upload Count (Last 3 Months)
-- ============================================================

SELECT 
  RANK() OVER (ORDER BY COUNT(DISTINCT d.id) DESC) as rank,
  u.user_id,
  u.email,
  u.full_name,
  u.user_type,
  COUNT(DISTINCT d.id) as images_uploaded,
  COUNT(DISTINCT d.claim_id) as claims_submitted,
  ROUND(AVG(fm.fraud_score), 2) as avg_fraud_score,
  MAX(d.upload_timestamp) as most_recent_upload,
  SUM(d.file_size_bytes) / 1024 / 1024 as total_storage_mb,
  ROUND(AVG(pm.total_duration_ms / 1000.0), 2) as avg_processing_seconds
FROM documents d
JOIN users u ON d.uploaded_by_user_id = u.user_id
LEFT JOIN fraud_metrics fm ON d.id = fm.document_id
LEFT JOIN image_processing_metrics pm ON d.id = pm.document_id
WHERE d.upload_timestamp >= NOW() - INTERVAL '3 months'
GROUP BY u.user_id, u.email, u.full_name, u.user_type
HAVING COUNT(DISTINCT d.id) > 0
ORDER BY images_uploaded DESC
LIMIT 20;


-- ============================================================
-- QUERY 5: Upload Statistics by User Type (3 Months)
-- ============================================================

SELECT 
  u.user_type,
  COUNT(DISTINCT u.user_id) as total_users,
  COUNT(DISTINCT d.id) as total_images,
  ROUND(AVG(COUNT(DISTINCT d.id))::NUMERIC, 2) as avg_images_per_user,
  COUNT(DISTINCT d.claim_id) as total_claims,
  ROUND(SUM(d.file_size_bytes) / 1024 / 1024, 2) as total_storage_mb,
  ROUND(AVG(fm.fraud_score), 2) as avg_fraud_score,
  COUNT(DISTINCT CASE WHEN fm.fraud_score > 70 THEN d.id END) as high_fraud_images,
  ROUND(AVG(pm.total_duration_ms / 1000.0), 2) as avg_processing_seconds
FROM users u
LEFT JOIN documents d ON u.user_id = d.uploaded_by_user_id 
  AND d.upload_timestamp >= NOW() - INTERVAL '3 months'
LEFT JOIN fraud_metrics fm ON d.id = fm.document_id
LEFT JOIN image_processing_metrics pm ON d.id = pm.document_id
GROUP BY u.user_type
ORDER BY total_images DESC;


-- ============================================================
-- QUERY 6: Document Type Distribution by Month (3 Months)
-- ============================================================

SELECT 
  DATE_TRUNC('month', d.upload_timestamp)::DATE as month,
  d.document_type,
  COUNT(DISTINCT d.id) as count,
  ROUND(COUNT(DISTINCT d.id)::NUMERIC / SUM(COUNT(DISTINCT d.id)) OVER (PARTITION BY DATE_TRUNC('month', d.upload_timestamp)) * 100, 2) as percentage,
  ROUND(AVG(fm.fraud_score), 2) as avg_fraud_score,
  COUNT(DISTINCT CASE WHEN d.verification_status = 'VALID' THEN d.id END) as valid_count
FROM documents d
LEFT JOIN fraud_metrics fm ON d.id = fm.document_id
WHERE d.upload_timestamp >= NOW() - INTERVAL '3 months'
GROUP BY DATE_TRUNC('month', d.upload_timestamp), d.document_type
ORDER BY month DESC, count DESC;


-- ============================================================
-- SAMPLE OUTPUT: Expected Results Format
-- ============================================================

/*
Expected Results for Query 1 (User Upload Counts):

user_id | email              | full_name      | user_type | total_images | valid_images | invalid_images | pending_images | avg_fraud_score | last_upload_date | total_storage_mb
--------|-------------------|----------------|-----------|--------------|--------------|----------------|----------------|-----------------|------------------|------------------
USR001  | john@example.com   | John Doe       | CUSTOMER  |     145      |    140       |      3         |      2         |     15.5        | 2026-04-20       |      420.5
USR002  | jane@example.com   | Jane Smith     | CUSTOMER  |     128      |    125       |      2         |      1         |     12.3        | 2026-04-19       |      385.2
USR003  | agent@example.com  | Agent Brown    | AGENT     |     112      |    108       |      2         |      2         |     18.7        | 2026-04-20       |      315.4
USR004  | mary@example.com   | Mary Johnson   | CUSTOMER  |     98       |     95       |      2         |      1         |      9.8        | 2026-04-18       |      280.1
USR005  | bob@example.com    | Bob Wilson     | CUSTOMER  |     87       |     83       |      3         |      1         |     14.2        | 2026-04-17       |      245.3

Expected Results for Query 3 (Monthly Analytics - Last 3 Months):

month      | total_images | total_users | total_claims | valid_images | invalid_images | valid_percentage | avg_fraud_score | high_fraud_count | storage_mb | avg_processing_seconds | medical_receipt_count | hospital_bill_count | lab_report_count | prescription_count
-----------|--------------|-------------|--------------|--------------|----------------|------------------|-----------------|------------------|------------|------------------------|----------------------|--------------------|-----------------|-----------
2026-04-01 |    1245      |    312      |     420      |    1210      |       28       |     97.19        |     14.5        |      18          |   3520.2   |        12.3            |         420          |        320         |      285        |    220
2026-03-01 |    1089      |    289      |     385      |    1052      |       32       |     96.60        |     15.8        |      22          |   3120.5   |        13.1            |         380          |        298         |      258        |    153
2026-02-01 |     945      |     256      |     325      |     913      |       25       |     96.60        |     13.2        |      15          |   2680.1   |        12.8            |         335          |        265         |      215        |    130
*/

-- ============================================================
-- HOW TO USE WITH PostgreSQL MCP
-- ============================================================

/*
@postgres Query: "Count images uploaded by users with 3-month analytics"
@postgres Execute: monthly_analytics_query
@postgres Display: Results dashboard
@postgres Export: CSV for browser visualization
*/
