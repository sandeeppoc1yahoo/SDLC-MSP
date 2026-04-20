# Health Insurance Claims - MCP Command Reference

Use these exact commands with Cline to build your claims system.

---

## 📋 PHASE 1: STORY CREATION (GitHub MCP)

### Command 1: Create Initial Stories
```
Create user stories for health insurance claims processing system:

Story 1 - Title: "Customer Document Upload"
As a customer, I want to upload my insurance documents 
(medical records, ID, invoices) 
So that I can submit my claim quickly

Acceptance Criteria:
- Support PDF, JPG, PNG file formats
- Maximum file size 10MB
- Show upload progress bar
- Display success confirmation
- Store safely on cloud storage
Estimate: 5 story points

Story 2 - Title: "Automatic Document Verification"
As a system, I want to verify uploaded documents 
So that we can process claims accurately and quickly

Acceptance Criteria:
- Extract text from documents using OCR
- Validate required fields present
- Check document authenticity
- Extract key data (dates, amounts, names)
- Flag suspicious documents
Estimate: 8 story points

Story 3 - Title: "Intelligent Claims Assessment"
As a system, I want to automatically assess if a claim is complete
So that valid claims are approved immediately

Acceptance Criteria:
- Check if all required documents present
- Verify all documents passed verification
- Detect fraud indicators
- Auto-approve if everything valid
- Flag incomplete/suspicious for review
Estimate: 13 story points

Story 4 - Title: "Real-time Claim Status Tracking"
As a customer, I want to see my claim status in real-time
So that I know exactly where my claim is in the process

Acceptance Criteria:
- Real-time status updates
- Email notifications on status change
- Web dashboard visibility
- Complete status history
- Estimated approval time
Estimate: 8 story points
```

**Output**: 4 GitHub Issues with complete requirements

---

## 📚 PHASE 2: BUSINESS REQUIREMENTS (Filesystem MCP)

### Command 2: Generate Comprehensive BRD
```
Generate a detailed Business Requirements Document for 
health insurance claims processing system with:

Executive Summary:
- Current process: 10 days manual review
- Target: < 24 hours automated processing
- Goal: 80% reduction in manual effort

Business Objectives:
- Process claims faster (10 days → 1 day)
- Reduce manual work (80% reduction)
- Improve customer satisfaction (target 95%)
- Minimize claim rejections

Functional Requirements:
1. Document Upload Module
   - Accept PDF, JPG, PNG files
   - Validate file type and size
   - Store with encryption
   - Return confirmation

2. Document Verification Module
   - OCR extraction of text and data
   - Field-level validation
   - Fraud detection
   - Quality assessment

3. Claims Assessment Module
   - Business rules engine
   - Auto-decision logic
   - Fraud flag handling
   - Report generation

4. Notification Module
   - Email alerts
   - SMS notifications
   - Dashboard updates
   - Audit logging

Non-Functional Requirements:
- Performance: Document upload < 5 sec, Assessment < 10 sec
- Availability: 99.5% uptime
- Security: HIPAA compliant, AES-256 encryption
- Scalability: Handle 10,000 claims/day
- Compliance: GDPR, PCI-DSS

Required Documents Checklist:
- Medical Authorization Form
- Proof of Insurance Coverage
- Medical Records/Invoice
- Patient Identification
- Treatment/Prescription Details

Success Metrics:
- 95% claims in 24 hours
- 99% data accuracy
- 98% customer satisfaction
- 80% automation rate
- Zero PII breaches
```

**Output**: claims-brd.md (Complete specifications document)

---

## 🏗️ PHASE 3: ARCHITECTURE DESIGN (Mermaid MCP)

### Command 3: Design System Architecture
```
Create C4 architecture diagram showing:

System Components:
1. Customer Portal (Frontend)
   - Upload interface
   - Status dashboard
   - Notification center

2. API Gateway
   - Authentication
   - Rate limiting
   - Request routing

3. Upload Service
   - File validation
   - S3 storage
   - Encryption

4. Verification Service
   - OCR processing
   - Text extraction
   - Data validation

5. Assessment Service
   - Business rules engine
   - Fraud detection
   - Decision logic

6. Notification Service
   - Email sender
   - SMS sender
   - Dashboard updater

7. Database
   - PostgreSQL (claims, documents)
   - Redis (caching)

8. Storage
   - AWS S3 (secure file storage)

9. Monitoring
   - CloudWatch
   - Logging
   - Alerting

Flows to Show:
1. Upload Flow: Customer → Portal → Upload Service → S3
2. Verification Flow: S3 → Verification Service → Database
3. Assessment Flow: Database → Assessment Service → Notification
4. Status Flow: Database → Dashboard → Customer
```

**Output**: 
- claims-architecture.mmd (C4 diagram)
- claims-dataflow.mmd (Data flows)
- claims-sequence.mmd (Sequence diagram)

---

## 🔌 PHASE 4: DEVELOPMENT (Coding MCP)

### Command 4: Analyze Code Structure
```
Recommend code architecture for health insurance claims system

Project Structure:
/src
  /api - API controllers
    upload.controller.ts
    verification.controller.ts
    assessment.controller.ts
    status.controller.ts
  
  /services - Business logic
    upload.service.ts
    ocr.service.ts
    verification.service.ts
    assessment.service.ts
    notification.service.ts
    fraud-detector.service.ts
  
  /models - Data models
    claim.model.ts
    document.model.ts
    assessment.model.ts
  
  /utils - Utilities
    validators.ts
    encryption.ts
    file-handler.ts
  
  /config - Configuration
    database.ts
    s3.ts
    auth.ts

Key Services to Build:
1. Upload Service
   - File validation
   - Size checks
   - Type validation
   - Virus scanning
   - S3 upload

2. OCR Service
   - Text extraction
   - Field recognition
   - Data parsing
   - Quality validation

3. Verification Service
   - Document type classification
   - Required fields check
   - Data validation
   - Completeness assessment

4. Assessment Service
   - Business rules engine
   - Fraud detection
   - Decision logic
   - Report generation

Provide:
- Code structure recommendations
- Design patterns to use
- Best practices
- Performance tips
- Testing strategy
```

**Output**: Code structure analysis and recommendations

---

## 📡 PHASE 5: API DESIGN (Fetch MCP)

### Command 5: Design REST APIs
```
Design REST APIs for health insurance claims processing:

Endpoints:

1. POST /api/v1/claims
   Create new claim
   Body: {
     customer_id, policy_number, claim_type
   }
   Returns: { claim_id, status, created_at }

2. POST /api/v1/claims/{claim_id}/documents
   Upload document to claim
   Form Data: { file, document_type }
   Returns: { document_id, upload_status, extraction_status }

3. GET /api/v1/claims/{claim_id}/documents
   List all documents in claim
   Returns: [{ document_id, type, status, extracted_data }]

4. POST /api/v1/claims/{claim_id}/verify
   Verify all documents
   Returns: {
     verification_status,
     missing_documents,
     invalid_documents,
     fraud_indicators
   }

5. POST /api/v1/claims/{claim_id}/assess
   Assess claim for approval
   Returns: {
     claim_status,
     decision,
     decision_reason,
     recommended_action
   }

6. GET /api/v1/claims/{claim_id}/status
   Get current claim status
   Returns: {
     claim_id,
     status,
     progress,
     documents_uploaded,
     documents_verified,
     last_updated
   }

7. GET /api/v1/claims/{claim_id}/audit-log
   Get audit trail
   Returns: [{ timestamp, action, actor, details }]

Error Handling:
- 400: Bad request
- 401: Unauthorized
- 403: Forbidden
- 404: Not found
- 409: Conflict
- 500: Server error

Authentication: JWT Bearer token
Rate Limiting: 100 requests/minute per user

Generate: Complete OpenAPI 3.0 specification
```

**Output**: claims-api.yaml (Complete API specification)

---

## ✅ PHASE 6: FUNCTIONAL TESTING (Puppeteer MCP)

### Command 6: Generate Test Suite
```
Create comprehensive test suite for health insurance claims:

Test Suites:

1. Document Upload Tests
   - Valid file upload (PDF, JPG, PNG)
   - File size validation (reject > 10MB)
   - File type validation (reject exe, zip, etc)
   - Upload progress display
   - Success confirmation message
   - Error handling for failed uploads

2. Document Verification Tests
   - OCR text extraction accuracy
   - Field detection and validation
   - Complete document check
   - Fraud indicator detection
   - Extracted data display
   - Invalid document flagging

3. Claims Assessment Tests
   - Auto-approval with valid documents
   - Pending review for incomplete docs
   - Rejection for fraudulent docs
   - Decision reason display
   - Status update in database

4. Status Tracking Tests
   - Real-time status updates
   - Email notification delivery
   - Dashboard status display
   - Status history visibility
   - Claim not found handling

5. User Interface Tests
   - Upload button functionality
   - File selection dialog
   - Progress bar accuracy
   - Success/error messages
   - Navigation between pages
   - Dashboard responsiveness

6. Performance Tests
   - Upload completes within 5 seconds
   - Verification within 2 minutes
   - Assessment within 10 seconds
   - Dashboard loads within 3 seconds

Test Coverage Target: > 85%

Generate: Complete Puppeteer test suite with all scenarios
```

**Output**: claims.test.ts (Complete test suite)

---

## ⚡ PHASE 7: PERFORMANCE TESTING (Web Scraping MCP)

### Command 7: Performance & Load Test
```
Generate performance test scenarios:

Test Scenarios:

Scenario 1: Normal Load
- 100 concurrent claims submissions
- 3-5 documents per claim
- Measure response times
- Monitor throughput
- Track error rates

Expected Results:
- Upload: < 5 sec
- Verification: < 2 min
- Assessment: < 10 sec
- No failed requests

Scenario 2: Peak Load
- 500 concurrent users
- 1000 documents processing
- Database connections
- S3 operations
- Email queue processing

Expected Results:
- Maintain performance targets
- Auto-scaling triggers
- No timeout errors

Scenario 3: Stress Test
- Gradually increase from 100 to 1000 users
- Identify system breaking point
- Verify auto-recovery
- Monitor resource usage

Scenario 4: Soak Test
- 300 concurrent users for 24 hours
- Monitor for memory leaks
- Check database connections
- Verify system stability

Scenario 5: Spike Test
- Normal load (100) → Peak (500) instantly
- Verify system handles spike
- Measure recovery time

Metrics to Track:
- Response time (min, max, avg, percentiles)
- Throughput (requests/sec)
- Error rate (%)
- Resource utilization (CPU, memory, disk)
- Database connections
- Queue depth

Generate: Complete performance report with graphs
```

**Output**: performance-report.json and performance-graphs.png

---

## 🏗️ PHASE 8: INFRASTRUCTURE (Terraform MCP)

### Command 8: Generate AWS Infrastructure
```
Generate Terraform configuration for AWS deployment:

Components:

1. VPC & Networking
   - VPC with CIDR 10.0.0.0/16
   - Public subnets (multi-AZ)
   - Private subnets (multi-AZ)
   - NAT Gateway
   - Route tables

2. Database
   - RDS PostgreSQL instance
   - t3.medium instance class
   - 100GB storage
   - Daily backups (30 day retention)
   - Multi-AZ deployment
   - Automated failover

3. Object Storage
   - S3 bucket for documents
   - Versioning enabled
   - Encryption (AES-256)
   - Access logging
   - Lifecycle policies

4. Container Registry
   - ECR repository
   - Image scanning enabled
   - Lifecycle policies

5. Compute
   - ECS cluster
   - Auto-scaling group (2-10 instances)
   - EC2 instances (t3.medium)
   - Docker container support

6. Load Balancing
   - Application Load Balancer
   - Health checks
   - Sticky sessions
   - SSL/TLS termination

7. Monitoring
   - CloudWatch log groups
   - CloudWatch alarms
   - SNS topics for alerts
   - CloudWatch dashboards

8. Security
   - Security groups
   - IAM roles
   - KMS encryption
   - VPC endpoints

9. DNS
   - Route 53 records
   - Health checks
   - Failover routing

Estimated AWS Costs:
- RDS: ~$200/month
- EC2: ~$300/month
- S3: ~$50/month
- Data Transfer: ~$100/month
- Total: ~$650/month

Generate: Complete Terraform configuration files
```

**Output**: infrastructure.tf (Complete AWS setup)

---

## 🔒 PHASE 9: SECURITY (Security MCP)

### Command 9: Security Audit & Scan
```
Perform comprehensive security audit:

Scans to Run:

1. Vulnerability Scanning
   - Check dependencies for CVEs
   - Identify outdated packages
   - Check for known vulnerabilities

2. Secrets Detection
   - Scan for hardcoded passwords
   - Look for API keys
   - Find database credentials
   - Detect AWS keys

3. SAST (Code Analysis)
   - SQL injection risks
   - XSS vulnerabilities
   - Authentication flaws
   - Input validation issues

4. Dependency Audit
   - License compliance
   - Vulnerable packages
   - Outdated versions
   - Supply chain risks

5. Compliance Check
   - HIPAA requirements
   - GDPR compliance
   - PCI-DSS (if payment handling)
   - SOC 2 readiness

6. Infrastructure Security
   - S3 bucket policies
   - Database security groups
   - VPC configuration
   - IAM permissions

7. OWASP Top 10 Check
   - Broken access control
   - Cryptographic failures
   - Injection vulnerabilities
   - Insecure design
   - Misconfiguration
   - Authentication failures

Compliance Requirements:
- HIPAA: Health data encryption and audit logs
- GDPR: Data minimization and privacy controls
- PCI-DSS: If handling payment data
- SOC 2: Security and availability controls

Generate: Detailed security audit report with:
- Findings and severity
- Remediation steps
- Compliance gaps
- Risk assessment
```

**Output**: security-audit-report.json

---

## 📊 PHASE 10: MONITORING (PostgreSQL MCP)

### Command 10: Setup Monitoring & Dashboards
```
Setup comprehensive monitoring system:

Metrics to Track:

1. Claims Processing Metrics
   - Total claims processed (per hour)
   - Average processing time
   - Approval rate (%)
   - Auto-approval vs manual review rate
   - Claims by type/status

2. Document Metrics
   - Documents uploaded (total)
   - Upload time (avg, p95, p99)
   - Verification time
   - OCR accuracy rate
   - Fraud detection rate

3. System Health
   - API response times
   - Error rate (%)
   - Database query performance
   - S3 operation latency
   - Cache hit rate

4. Infrastructure
   - CPU utilization
   - Memory usage
   - Disk space
   - Network throughput
   - Database connections

5. Alerts to Configure

   Critical:
   - Error rate > 5%
   - Database connection pool exhausted
   - S3 upload failures > 1%
   - API response time > 5 sec
   
   Warning:
   - Error rate > 2%
   - CPU > 80%
   - Memory > 85%
   - Disk space < 10%
   - Database connection > 80%

6. Dashboards to Create
   - Executive Dashboard (top metrics)
   - Operations Dashboard (system health)
   - Claims Dashboard (processing metrics)
   - Security Dashboard (threats, audit logs)
   - Performance Dashboard (latencies, throughput)

7. SLA Tracking
   - 95% claims within 24 hours
   - 99% system uptime
   - 99% document accuracy
   - 98% customer satisfaction

Generate:
- PostgreSQL schema for metrics
- Monitoring queries
- Alert definitions
- Dashboard configurations
- SLA tracking setup
```

**Output**: monitoring-setup.sql and dashboard-config.json

---

## 🎯 Quick Command Summary

| Phase | Command | Output |
|-------|---------|--------|
| 1 | Create user stories | GitHub Issues (4) |
| 2 | Generate BRD | claims-brd.md |
| 3 | Design architecture | Diagrams + flows |
| 4 | Code structure | Recommendations |
| 5 | Design APIs | claims-api.yaml |
| 6 | Create tests | claims.test.ts |
| 7 | Performance tests | performance-report.json |
| 8 | Infrastructure | infrastructure.tf |
| 9 | Security audit | security-audit-report.json |
| 10 | Setup monitoring | monitoring.sql + dashboards |

---

## 🚀 Run These Commands in Order

1. Copy/paste each command into Cline
2. Wait for output
3. Review and save output files
4. Move to next phase
5. Each phase feeds into next

**Total time: 2-3 weeks to production**

All artifacts go to Git for version control!

---

**Start with Phase 1 - Story Creation!** 🏥
