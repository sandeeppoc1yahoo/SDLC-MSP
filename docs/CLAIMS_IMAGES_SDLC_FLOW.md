# SDLC Flow for Health Insurance Claims Image Handling using MCPs

**Document Version**: 1.0  
**Created**: April 19, 2026  
**Purpose**: Define complete Software Development Life Cycle for Claims Image Processing  
**Scope**: End-to-end image handling workflow using Model Context Protocol servers

---

## 📋 Table of Contents

1. [Executive Summary](#executive-summary)
2. [Image Handling Workflow Overview](#image-handling-workflow-overview)
3. [SDLC Phases with MCP Mapping](#sdlc-phases-with-mcp-mapping)
4. [Detailed Phase Workflows](#detailed-phase-workflows)
5. [MCP Command Reference for Image Handling](#mcp-command-reference-for-image-handling)
6. [Deployment Architecture](#deployment-architecture)
7. [Testing Strategy](#testing-strategy)
8. [Implementation Checklist](#implementation-checklist)

---

## Executive Summary

This document outlines the complete SDLC for handling health insurance claims images (documents, receipts, medical records, etc.) using 10 integrated MCP servers. The workflow covers:

- **Image Upload & Ingestion** - User story creation and requirement documentation
- **Image Processing** - Architecture design and coding implementation
- **OCR & Verification** - API design and functional testing
- **Validation & Quality** - Performance testing and security scanning
- **Storage & Management** - Infrastructure as Code deployment
- **Monitoring & Compliance** - Observability and operational tracking

| Phase | MCP Server | Purpose |
|-------|-----------|---------|
| 1️⃣ Planning | GitHub | Define image handling requirements |
| 2️⃣ Requirements | Filesystem | Document BRD for image operations |
| 3️⃣ Design | Mermaid | Architecture diagrams for image pipeline |
| 4️⃣ Development | Codebase Context | Code implementation for image handlers |
| 5️⃣ API | Fetch | Design image processing APIs |
| 6️⃣ Functional Testing | Puppeteer | Test image upload and UI flows |
| 7️⃣ Performance Testing | Web Scraping | Load test image processing |
| 8️⃣ Infrastructure | Terraform | Deploy image storage and processing |
| 9️⃣ Security | Security MCP | Scan for vulnerabilities in image code |
| 🔟 Monitoring | PostgreSQL | Track image processing metrics |

---

## Image Handling Workflow Overview

```
┌─────────────────────────────────────────────────────────────────┐
│                    CLAIMS IMAGE PROCESSING PIPELINE               │
└─────────────────────────────────────────────────────────────────┘

┌─── UPLOAD STAGE ──────────────────────────────────────────┐
│                                                             │
│  User → Portal → Select Images → Validate → Upload to S3   │
│                                                             │
└─────────────────────────────────────────────────────────────┘
                          ↓
┌─── INGESTION STAGE ───────────────────────────────────────┐
│                                                             │
│  Receive → Queue → Extract Metadata → Analyze Format      │
│                                                             │
└─────────────────────────────────────────────────────────────┘
                          ↓
┌─── PROCESSING STAGE ──────────────────────────────────────┐
│                                                             │
│  OCR → Extract Text → Detect Document Type → Validate     │
│                                                             │
└─────────────────────────────────────────────────────────────┘
                          ↓
┌─── VERIFICATION STAGE ────────────────────────────────────┐
│                                                             │
│  Check Fields → Validate Data → Fraud Detection → Grade   │
│                                                             │
└─────────────────────────────────────────────────────────────┘
                          ↓
┌─── STORAGE STAGE ─────────────────────────────────────────┐
│                                                             │
│  Archive → Index → Create Audit Trail → Update Status     │
│                                                             │
└─────────────────────────────────────────────────────────────┘
                          ↓
┌─── MONITORING STAGE ──────────────────────────────────────┐
│                                                             │
│  Log Metrics → Alert → Track Performance → Compliance     │
│                                                             │
└─────────────────────────────────────────────────────────────┘
```

---

## SDLC Phases with MCP Mapping

### Phase 1: Planning & Story Creation (GitHub MCP)

**Objective**: Define all requirements for claims image handling

**GitHub MCP Tasks**:

```yaml
Epic: "Health Insurance Claims Image Processing System"
  
Stories:
  - Story 1: "User uploads medical document images"
    - Acceptance Criteria:
      - Support PDF, JPG, PNG formats
      - Max 50MB file size
      - Validate file type on client
      - Show upload progress bar
    - Story Points: 5
    - Labels: [image-handling, upload, frontend]
    
  - Story 2: "System extracts text from images using OCR"
    - Acceptance Criteria:
      - Process images asynchronously
      - Support English and multiple languages
      - Return confidence scores
      - Handle corrupted images gracefully
    - Story Points: 8
    - Labels: [image-processing, ocr, backend]
    
  - Story 3: "Validate extracted document information"
    - Acceptance Criteria:
      - Check required fields present
      - Validate data format
      - Cross-reference with claim info
      - Flag missing/invalid data
    - Story Points: 5
    - Labels: [validation, business-logic]
    
  - Story 4: "Detect fraud indicators in images"
    - Acceptance Criteria:
      - Analyze image quality
      - Detect tampering signs
      - Compare with known fraud patterns
      - Generate fraud score
    - Story Points: 13
    - Labels: [fraud-detection, security, ml]
    
  - Story 5: "Archive and index processed images"
    - Acceptance Criteria:
      - Store in S3/cloud storage
      - Create searchable index
      - Maintain audit trail
      - Support retention policies
    - Story Points: 5
    - Labels: [storage, archive, compliance]
    
  - Story 6: "Monitor image processing performance"
    - Acceptance Criteria:
      - Track processing time per image
      - Monitor storage usage
      - Alert on failures
      - Generate reports
    - Story Points: 5
    - Labels: [monitoring, observability]
```

**MCP Commands**:
```bash
@github Create Epic: "Health Insurance Claims Image Processing System"
@github Create Story: "User uploads medical document images" in epic
@github Add acceptance criteria to story
@github Estimate story points: 5
@github Link story to project: "Claims System"
@github Create sprint: "Claims Image Handling Sprint 1"
@github Add stories to sprint
```

---

### Phase 2: Requirements Documentation (Filesystem MCP)

**Objective**: Document detailed business requirements for image handling

**Filesystem MCP Tasks**:

**BRD Document Structure**:
```
/claims-image-handling/
├── brd-claims-images.md
│   - Executive Summary
│   - Scope & Objectives
│   - Key Requirements
│   - Success Metrics
│
├── functional-requirements.md
│   - Image Upload Requirements
│   - Image Processing Requirements
│   - OCR Requirements
│   - Validation Requirements
│   - Fraud Detection Requirements
│   - Storage & Archive Requirements
│
├── non-functional-requirements.md
│   - Performance (< 30 sec per image)
│   - Security (encryption, data privacy)
│   - Scalability (1000+ images/day)
│   - Availability (99.9% uptime)
│   - Disaster Recovery (RTO/RPO)
│
├── data-requirements.md
│   - Image Metadata Schema
│   - OCR Output Format
│   - Validation Results Schema
│   - Fraud Scores Schema
│
├── compliance-requirements.md
│   - HIPAA Compliance
│   - Data Retention Policies
│   - Audit Logging
│   - Data Deletion Procedures
│
└── test-requirements.md
    - Unit Test Requirements
    - Integration Test Requirements
    - Performance Test Requirements
    - Security Test Requirements
```

**BRD Content - Functional Requirements**:
```markdown
## Image Upload Requirements

### Requirement: IMG-001 - Supported File Formats
- **Description**: System must accept image documents in multiple formats
- **Specifications**:
  - PDF (v1.4+)
  - JPG (JPEG baseline)
  - PNG (24-bit and 32-bit)
  - TIFF (RGB and Grayscale)
  - Max resolution: 5000x5000 pixels
  - Max file size: 50 MB
- **Traceability**: Story-2 (User uploads medical document images)
- **Priority**: P0 (Critical)

### Requirement: IMG-002 - Asynchronous Processing
- **Description**: Image processing must happen asynchronously to not block uploads
- **Specifications**:
  - Images queued immediately after upload
  - User receives confirmation within 5 seconds
  - Processing happens in background
  - User notified when processing completes
  - Queue depth monitored and scaled dynamically
- **Traceability**: Story-4 (System extracts text from images using OCR)
- **Priority**: P0 (Critical)

### Requirement: IMG-003 - OCR Accuracy
- **Description**: Extracted text must meet accuracy standards
- **Specifications**:
  - Confidence score provided for each extraction
  - Minimum 90% accuracy for clear documents
  - Minimum 75% accuracy for poor quality documents
  - Multiple language support (EN, FR, ES, DE, IT)
  - Human review queue for low confidence extractions
- **Traceability**: Story-4 (System extracts text from images using OCR)
- **Priority**: P0 (Critical)

## Image Validation Requirements

### Requirement: IMG-004 - Required Field Validation
- **Description**: Extracted data must contain all required fields for claim type
- **Specifications**:
  - Medical Receipt: Patient name, Date, Amount, Provider, Services
  - Hospital Bill: Patient ID, Admission date, Discharge date, Procedures, Total
  - Lab Report: Patient name, Test date, Test type, Results, Provider
  - Prescription: Patient name, Medication, Quantity, Prescriber, Date
- **Traceability**: Story-5 (Validate extracted document information)
- **Priority**: P0 (Critical)

### Requirement: IMG-005 - Data Format Validation
- **Description**: Extracted fields must match expected formats
- **Specifications**:
  - Date fields: ISO 8601 format validation
  - Amount fields: Numeric with max 2 decimal places
  - Names: Alphanumeric with length limits
  - Phone/ID: Format validation
- **Traceability**: Story-5 (Validate extracted document information)
- **Priority**: P1 (High)

## Fraud Detection Requirements

### Requirement: IMG-006 - Image Quality Analysis
- **Description**: Detect potential tampering or quality issues
- **Specifications**:
  - Resolution check (minimum 150 DPI for documents)
  - Color/B&W analysis
  - Edge detection for cut/cropped documents
  - Blur detection
  - Compression artifacts detection
- **Traceability**: Story-6 (Detect fraud indicators in images)
- **Priority**: P1 (High)

### Requirement: IMG-007 - Fraud Score Calculation
- **Description**: Calculate composite fraud risk score
- **Specifications**:
  - Score range: 0-100 (0=low risk, 100=high risk)
  - Components:
    - Image Quality: 20%
    - Data Anomalies: 30%
    - Pattern Matching: 30%
    - Cross-reference Checks: 20%
  - Flagged for manual review if score > 70
- **Traceability**: Story-6 (Detect fraud indicators in images)
- **Priority**: P1 (High)

## Storage & Archive Requirements

### Requirement: IMG-008 - Secure Storage
- **Description**: Store images securely with encryption and audit trail
- **Specifications**:
  - AES-256 encryption at rest
  - TLS encryption in transit
  - S3 versioning enabled
  - Access logging to CloudTrail
  - Lifecycle policies for archival
  - MFA delete protection
- **Traceability**: Story-7 (Archive and index processed images)
- **Priority**: P0 (Critical)

### Requirement: IMG-009 - Audit Trail
- **Description**: Maintain complete audit trail of image access
- **Specifications**:
  - Log all uploads with timestamp, user, filename
  - Log all downloads with timestamp, user, purpose
  - Log all processing operations with parameters
  - Log all policy decisions (approval/rejection)
  - Immutable audit log retention for 7 years
- **Traceability**: Story-7 (Archive and index processed images)
- **Priority**: P0 (Critical)
```

**MCP Commands**:
```bash
@filesystem Create file: brd-claims-images.md
@filesystem Create file: functional-requirements.md
@filesystem Create file: non-functional-requirements.md
@filesystem Create file: data-requirements.md
@filesystem Create file: compliance-requirements.md
@filesystem Create file: traceability-matrix.md
@filesystem List all requirements: Show traceability matrix
```

---

### Phase 3: Architecture Design (Mermaid MCP)

**Objective**: Design the system architecture for image handling

**Mermaid MCP - C4 Architecture Diagram**:

```
C4 Container Diagram: "Claims Image Processing System"

Person customer as "Customer"
Person claims_agent as "Claims Agent"
Person compliance_officer as "Compliance Officer"

System claims_system as "Claims Management System" {
    Container web_portal as "Web Portal" {
        Component image_upload_ui as "Image Upload UI"
        Component image_viewer as "Image Viewer"
    }
    
    Container api_layer as "API Layer" {
        Component image_upload_api as "Image Upload API"
        Component image_retrieval_api as "Image Retrieval API"
        Component image_processing_api as "Image Processing API"
    }
    
    Container processing_layer as "Processing Layer" {
        Component image_validator as "Image Validator"
        Component ocr_processor as "OCR Processor"
        Component data_extractor as "Data Extractor"
        Component fraud_detector as "Fraud Detector"
        Component document_classifier as "Document Classifier"
    }
    
    Container storage_layer as "Storage Layer" {
        Component s3_bucket as "S3 Image Store"
        Component postgres_db as "PostgreSQL Metadata DB"
        Component elasticsearch as "Elasticsearch Index"
    }
    
    Container monitoring_layer as "Monitoring Layer" {
        Component metrics_collector as "Metrics Collector"
        Component alerts_engine as "Alerts Engine"
        Component audit_logger as "Audit Logger"
    }
}

System external_services as "External Services" {
    Container ocr_service as "OCR Service (AWS Textract)"
    Container s3_service as "AWS S3"
    Container cloudwatch as "CloudWatch Monitoring"
}

customer --> image_upload_ui: "Upload image"
claims_agent --> image_viewer: "View processed image"
compliance_officer --> audit_logger: "Monitor compliance"

image_upload_ui --> image_upload_api: "POST /upload"
image_viewer --> image_retrieval_api: "GET /images"
image_upload_api --> image_validator: "Validate format"
image_validator --> ocr_processor: "Send for OCR"
ocr_processor --> ocr_service: "Call OCR API"
ocr_service --> data_extractor: "Return extracted text"
data_extractor --> fraud_detector: "Analyze extracted data"
fraud_detector --> document_classifier: "Classify document type"
document_classifier --> s3_bucket: "Store processed image"
s3_bucket --> postgres_db: "Store metadata"
postgres_db --> elasticsearch: "Index for search"

metrics_collector --> postgres_db: "Collect metrics"
metrics_collector --> cloudwatch: "Send to CloudWatch"
cloudwatch --> alerts_engine: "Trigger alerts"
audit_logger --> postgres_db: "Log all operations"
```

**Data Flow Diagram**:

```
Sequence Diagram: "Image Upload and Processing Flow"

participant Customer
participant Portal as "Web Portal"
participant API as "Upload API"
participant Queue as "Processing Queue"
participant OCR as "OCR Processor"
participant Validation as "Validator"
participant Storage as "S3 + DB"
participant Monitoring as "Monitoring"

Customer->>Portal: Select and upload image file
Portal->>API: POST /api/images/upload (multipart/form-data)
API->>Portal: 202 Accepted (Upload ID)
Portal->>Customer: Show upload progress

API->>Queue: Enqueue image for processing
Queue->>Monitoring: Log: Image queued

Queue->>OCR: Extract text from image (async job)
OCR->>OCR: Run OCR on image
OCR->>Validation: Return extracted text

Validation->>Validation: Validate required fields
Validation->>Validation: Check data formats
Validation->>Validation: Calculate fraud score

Validation->>Storage: Store image in S3
Validation->>Storage: Store metadata in PostgreSQL
Validation->>Storage: Index in Elasticsearch

Storage->>Monitoring: Log completion
Monitoring->>Customer: Notify: Processing complete

Customer->>Portal: View processing results
Portal->>API: GET /api/images/{id}/results
API->>Storage: Retrieve metadata and status
Storage->>Portal: Return results with confidence scores
Portal->>Customer: Display extracted data and verification status
```

**Deployment Architecture Diagram**:

```
Diagram: "Image Processing Infrastructure"

Cloud AWS {
    Region "us-east-1" {
        AZ1 {
            EC2 "Web Servers" [
                Instance: image-upload-1
                Instance: image-upload-2
            ]
            ALB "Load Balancer"
        }
        
        AZ2 {
            EC2 "Processing Servers" [
                Instance: ocr-processor-1
                Instance: ocr-processor-2
                Instance: fraud-detector-1
            ]
        }
        
        Services {
            S3 "Image Storage Bucket"
            RDS PostgreSQL "Metadata DB"
            ElastiCache Redis "Queue & Cache"
            Elasticsearch "Search Index"
        }
        
        Monitoring {
            CloudWatch "Metrics & Logs"
            SNS "Alerting"
        }
    }
}

OnPremise DataCenter {
    BackupStorage "Backup Vault"
}

InternetGateway --> ALB --> WebServers
ProcessingServers --> S3
ProcessingServers --> RDS
ProcessingServers --> Elasticsearch
CloudWatch --> SNS
```

**MCP Commands**:
```bash
@mermaid Create C4 diagram: "Claims Image Processing System Architecture"
@mermaid Create sequence diagram: "Image Upload and Processing Flow"
@mermaid Create deployment diagram: "Image Processing Infrastructure"
@mermaid Create data flow diagram: "Image Processing Data Pipeline"
@mermaid Create ER diagram: "Image Metadata Database Schema"
```

---

### Phase 4: Development Implementation (Codebase Context MCP)

**Objective**: Implement image handling code modules

**Code Module Structure**:

```
src/
├── modules/
│   ├── image-upload/
│   │   ├── upload.controller.ts
│   │   ├── upload.service.ts
│   │   ├── upload.validator.ts
│   │   └── upload.types.ts
│   │
│   ├── image-processing/
│   │   ├── processor.service.ts
│   │   ├── ocr.service.ts
│   │   ├── classifier.service.ts
│   │   └── processing.queue.ts
│   │
│   ├── image-validation/
│   │   ├── validator.service.ts
│   │   ├── field-validator.ts
│   │   ├── format-validator.ts
│   │   └── validation.types.ts
│   │
│   ├── fraud-detection/
│   │   ├── fraud-detector.service.ts
│   │   ├── image-quality-analyzer.ts
│   │   ├── anomaly-detector.ts
│   │   └── fraud-score.calculator.ts
│   │
│   ├── image-storage/
│   │   ├── storage.service.ts
│   │   ├── s3.adapter.ts
│   │   ├── audit-logger.ts
│   │   └── encryption.service.ts
│   │
│   └── image-retrieval/
│       ├── retrieval.controller.ts
│       ├── retrieval.service.ts
│       ├── search.service.ts
│       └── retrieval.types.ts
│
├── utils/
│   ├── image-validators.ts
│   ├── error-handlers.ts
│   └── constants.ts
│
├── tests/
│   ├── upload.test.ts
│   ├── processing.test.ts
│   ├── validation.test.ts
│   └── fraud-detection.test.ts
│
└── config/
    ├── storage.config.ts
    ├── ocr.config.ts
    └── processing.config.ts
```

**Sample Implementation - Upload Controller**:

```typescript
// src/modules/image-upload/upload.controller.ts
import { Controller, Post, Get, Param, Body, UseInterceptors, UploadedFile } from '@nestjs/common';
import { FileInterceptor } from '@nestjs/platform-express';
import { UploadService } from './upload.service';
import { ImageValidationPipe } from './upload.validator';
import { UploadResponse, ProcessingStatus } from './upload.types';

@Controller('api/images')
export class UploadController {
  constructor(private uploadService: UploadService) {}

  @Post('upload')
  @UseInterceptors(FileInterceptor('file'))
  async uploadImage(
    @UploadedFile(ImageValidationPipe) file: Express.Multer.File,
    @Body() metadata: any
  ): Promise<UploadResponse> {
    /**
     * SDLC Phase 4: Development
     * - Validate file format (type, size, resolution)
     * - Store original image
     * - Queue for asynchronous processing
     * - Return upload ID for tracking
     */
    const result = await this.uploadService.handleUpload(file, metadata);
    
    return {
      uploadId: result.uploadId,
      fileName: result.fileName,
      status: 'QUEUED',
      message: 'Image queued for processing'
    };
  }

  @Get('status/:uploadId')
  async getProcessingStatus(@Param('uploadId') uploadId: string): Promise<ProcessingStatus> {
    /**
     * SDLC Phase 4: Development
     * - Retrieve processing status from queue/database
     * - Return current stage: QUEUED, PROCESSING, COMPLETED, FAILED
     * - Include progress metrics
     */
    return this.uploadService.getStatus(uploadId);
  }

  @Get('results/:uploadId')
  async getProcessingResults(@Param('uploadId') uploadId: string) {
    /**
     * SDLC Phase 4: Development
     * - Retrieve OCR extraction results
     * - Include validation status
     * - Include fraud score and confidence levels
     */
    return this.uploadService.getResults(uploadId);
  }
}
```

**Sample Implementation - Processing Service**:

```typescript
// src/modules/image-processing/processor.service.ts
import { Injectable } from '@nestjs/common';
import { OCRService } from './ocr.service';
import { ClassifierService } from './classifier.service';
import { ValidationService } from '../image-validation/validator.service';
import { FraudDetectorService } from '../fraud-detection/fraud-detector.service';

@Injectable()
export class ProcessorService {
  constructor(
    private ocrService: OCRService,
    private classifier: ClassifierService,
    private validator: ValidationService,
    private fraudDetector: FraudDetectorService
  ) {}

  /**
   * SDLC Phase 4: Development
   * Main image processing pipeline coordinating all services
   */
  async processImage(imageId: string, imagePath: string) {
    console.log(`[PROCESSOR] Starting pipeline for image: ${imageId}`);

    // Step 1: Extract text using OCR
    const ocrResult = await this.ocrService.extractText(imagePath);
    console.log(`[OCR] Extraction complete. Confidence: ${ocrResult.confidence}`);

    // Step 2: Classify document type
    const docType = await this.classifier.classify(ocrResult.text, imagePath);
    console.log(`[CLASSIFIER] Document type: ${docType.type}`);

    // Step 3: Validate extracted data
    const validationResult = await this.validator.validate(
      ocrResult.text,
      docType.type
    );
    console.log(`[VALIDATOR] Validation status: ${validationResult.status}`);

    // Step 4: Detect fraud indicators
    const fraudScore = await this.fraudDetector.analyze(
      imagePath,
      ocrResult.text,
      validationResult
    );
    console.log(`[FRAUD DETECTOR] Fraud score: ${fraudScore.score}`);

    return {
      imageId,
      ocrResult,
      documentType: docType,
      validationResult,
      fraudScore,
      processingTime: Date.now() - startTime
    };
  }
}
```

**MCP Commands**:
```bash
@codebase Create module: image-upload
@codebase Analyze dependencies in: image-upload module
@codebase Suggest refactoring for: ProcessorService
@codebase Review code quality in: image-processing module
@codebase Find potential bugs in: fraud-detector.service.ts
@codebase Generate test stubs for: upload.controller.ts
```

---

### Phase 5: API Design (Fetch MCP)

**Objective**: Design and test image handling APIs

**OpenAPI/Swagger Specification**:

```yaml
openapi: 3.0.0
info:
  title: Claims Image Processing API
  description: API for uploading, processing, and retrieving claim images
  version: 1.0.0
servers:
  - url: https://api.claims-system.com/v1

paths:
  /images/upload:
    post:
      summary: Upload a claim document image
      operationId: uploadImage
      tags:
        - Images
      requestBody:
        required: true
        content:
          multipart/form-data:
            schema:
              type: object
              properties:
                file:
                  type: string
                  format: binary
                  description: Image file (PDF, JPG, PNG, TIFF)
                claimId:
                  type: string
                  description: Associated claim ID
                documentType:
                  type: string
                  enum: [RECEIPT, BILL, LAB_REPORT, PRESCRIPTION]
              required:
                - file
                - claimId
      responses:
        '202':
          description: Image accepted for processing
          content:
            application/json:
              schema:
                type: object
                properties:
                  uploadId:
                    type: string
                    format: uuid
                  status:
                    type: string
                    enum: [QUEUED, PROCESSING, COMPLETED, FAILED]
                  message:
                    type: string
        '400':
          description: Invalid file format or metadata
        '413':
          description: File too large (max 50MB)

  /images/status/{uploadId}:
    get:
      summary: Get image processing status
      operationId: getProcessingStatus
      tags:
        - Images
      parameters:
        - name: uploadId
          in: path
          required: true
          schema:
            type: string
            format: uuid
      responses:
        '200':
          description: Current processing status
          content:
            application/json:
              schema:
                type: object
                properties:
                  uploadId:
                    type: string
                  status:
                    type: string
                    enum: [QUEUED, PROCESSING, COMPLETED, FAILED]
                  progress:
                    type: integer
                    minimum: 0
                    maximum: 100
                  estimatedTime:
                    type: integer
                    description: Seconds remaining

  /images/results/{uploadId}:
    get:
      summary: Get image processing results
      operationId: getProcessingResults
      tags:
        - Images
      parameters:
        - name: uploadId
          in: path
          required: true
          schema:
            type: string
      responses:
        '200':
          description: Processing results
          content:
            application/json:
              schema:
                type: object
                properties:
                  uploadId:
                    type: string
                  documentType:
                    type: string
                  extractedText:
                    type: string
                  extractedData:
                    type: object
                    additionalProperties:
                      type: string
                  ocrConfidence:
                    type: number
                    minimum: 0
                    maximum: 1
                  validationStatus:
                    type: string
                    enum: [VALID, INVALID, PARTIAL]
                  validationErrors:
                    type: array
                    items:
                      type: object
                      properties:
                        field:
                          type: string
                        error:
                          type: string
                  fraudScore:
                    type: number
                    minimum: 0
                    maximum: 100
                  fraudIndicators:
                    type: array
                    items:
                      type: string
                  processingTimeMs:
                    type: integer

  /images/{imageId}/download:
    get:
      summary: Download processed image with results
      operationId: downloadImage
      tags:
        - Images
      parameters:
        - name: imageId
          in: path
          required: true
          schema:
            type: string
        - name: format
          in: query
          schema:
            type: string
            enum: [PDF, ZIP]
            default: PDF
      responses:
        '200':
          description: Image document with processing results
          content:
            application/pdf:
              schema:
                type: string
                format: binary
```

**API Usage Examples**:

```bash
# Example 1: Upload image
curl -X POST https://api.claims-system.com/v1/images/upload \
  -H "Authorization: Bearer <token>" \
  -F "file=@medical_receipt.jpg" \
  -F "claimId=CLM-2026-001234" \
  -F "documentType=RECEIPT"

# Response:
{
  "uploadId": "550e8400-e29b-41d4-a716-446655440000",
  "status": "QUEUED",
  "message": "Image queued for processing"
}

# Example 2: Check status
curl https://api.claims-system.com/v1/images/status/550e8400-e29b-41d4-a716-446655440000 \
  -H "Authorization: Bearer <token>"

# Response:
{
  "uploadId": "550e8400-e29b-41d4-a716-446655440000",
  "status": "PROCESSING",
  "progress": 65,
  "estimatedTime": 15
}

# Example 3: Get results
curl https://api.claims-system.com/v1/images/results/550e8400-e29b-41d4-a716-446655440000 \
  -H "Authorization: Bearer <token>"

# Response:
{
  "uploadId": "550e8400-e29b-41d4-a716-446655440000",
  "documentType": "MEDICAL_RECEIPT",
  "extractedData": {
    "patientName": "John Doe",
    "visitDate": "2026-04-15",
    "amount": "250.00",
    "provider": "City Medical Clinic"
  },
  "ocrConfidence": 0.95,
  "validationStatus": "VALID",
  "validationErrors": [],
  "fraudScore": 12,
  "fraudIndicators": [],
  "processingTimeMs": 3500
}
```

**MCP Commands**:
```bash
@fetch Test API endpoint: POST /images/upload with sample image
@fetch Validate API response against OpenAPI schema
@fetch Generate API documentation from OpenAPI spec
@fetch Test image retrieval API: GET /images/results/{id}
@fetch Performance test: 100 parallel image uploads
@fetch Validate error responses for invalid inputs
```

---

### Phase 6: Functional Testing (Puppeteer MCP)

**Objective**: Test image upload UI flows and end-to-end workflows

**Test Scenarios**:

```typescript
// test/image-upload.e2e.spec.ts

describe('Image Upload E2E Tests', () => {
  let page: Page;
  let browser: Browser;

  beforeAll(async () => {
    browser = await puppeteer.launch();
    page = await browser.newPage();
  });

  afterEach(async () => {
    await page.goto('about:blank');
  });

  afterAll(async () => {
    await browser.close();
  });

  /**
   * SDLC Phase 6: Functional Testing
   * Test Case: FT-001 - Upload Valid Image
   */
  test('FT-001: User can upload valid image', async () => {
    // Navigate to claims portal
    await page.goto('https://claims-system.com/portal');

    // Click upload button
    await page.click('[data-testid="upload-btn"]');

    // Select file
    const inputFile = await page.$('input[type="file"]');
    await inputFile.uploadFile('./test-data/valid-receipt.jpg');

    // Wait for upload to complete
    await page.waitForFunction(
      () => document.querySelector('[data-testid="success-msg"]'),
      { timeout: 30000 }
    );

    // Verify success message
    const successMsg = await page.$eval(
      '[data-testid="success-msg"]',
      (el) => el.textContent
    );
    expect(successMsg).toContain('Image uploaded successfully');

    // Take screenshot for documentation
    await page.screenshot({ path: './test-results/upload-success.png' });
  });

  /**
   * SDLC Phase 6: Functional Testing
   * Test Case: FT-002 - Reject Invalid File Type
   */
  test('FT-002: System rejects invalid file type', async () => {
    await page.goto('https://claims-system.com/portal');
    await page.click('[data-testid="upload-btn"]');

    const inputFile = await page.$('input[type="file"]');
    await inputFile.uploadFile('./test-data/invalid-file.txt');

    // Wait for error message
    await page.waitForFunction(
      () => document.querySelector('[data-testid="error-msg"]'),
      { timeout: 5000 }
    );

    // Verify error message
    const errorMsg = await page.$eval(
      '[data-testid="error-msg"]',
      (el) => el.textContent
    );
    expect(errorMsg).toContain('Invalid file type');
  });

  /**
   * SDLC Phase 6: Functional Testing
   * Test Case: FT-003 - Display Processing Progress
   */
  test('FT-003: Display processing progress bar', async () => {
    await page.goto('https://claims-system.com/portal');
    await page.click('[data-testid="upload-btn"]');

    const inputFile = await page.$('input[type="file"]');
    await inputFile.uploadFile('./test-data/large-document.pdf');

    // Verify progress bar appears
    await page.waitForSelector('[data-testid="progress-bar"]', {
      timeout: 5000
    });

    // Verify progress increases
    let previousProgress = 0;
    for (let i = 0; i < 10; i++) {
      await page.waitForTimeout(500);
      const progress = await page.$eval(
        '[data-testid="progress-bar"]',
        (el) => parseInt(el.getAttribute('aria-valuenow'))
      );
      expect(progress).toBeGreaterThanOrEqual(previousProgress);
      previousProgress = progress;
    }
  });

  /**
   * SDLC Phase 6: Functional Testing
   * Test Case: FT-004 - View Processing Results
   */
  test('FT-004: User can view processing results', async () => {
    // Upload image first
    await page.goto('https://claims-system.com/portal');
    await page.click('[data-testid="upload-btn"]');
    const inputFile = await page.$('input[type="file"]');
    await inputFile.uploadFile('./test-data/valid-receipt.jpg');

    // Wait for completion and redirect to results
    await page.waitForNavigation({ waitUntil: 'networkidle0' });

    // Verify results page elements
    await page.waitForSelector('[data-testid="extracted-data"]');
    const extractedData = await page.$eval(
      '[data-testid="extracted-data"]',
      (el) => el.textContent
    );
    expect(extractedData).toContain('Amount:');

    // Verify confidence score displayed
    const confidence = await page.$eval(
      '[data-testid="ocr-confidence"]',
      (el) => parseFloat(el.textContent)
    );
    expect(confidence).toBeGreaterThan(0);
  });

  /**
   * SDLC Phase 6: Functional Testing
   * Test Case: FT-005 - Download Results
   */
  test('FT-005: User can download processing results', async () => {
    // Navigate to results page
    await page.goto('https://claims-system.com/results/550e8400-e29b-41d4-a716-446655440000');

    // Click download button
    const downloadPromise = page.waitForEvent('popup');
    await page.click('[data-testid="download-pdf-btn"]');

    // Verify file download initiated
    expect(downloadPromise).toBeDefined();
  });
});
```

**MCP Commands**:
```bash
@puppeteer Test scenario: User uploads valid image file
@puppeteer Verify UI displays processing progress bar
@puppeteer Test error case: Upload invalid file type
@puppeteer Verify extracted data displays correctly
@puppeteer Test file download functionality
@puppeteer Generate accessibility report for upload form
@puppeteer Capture screenshots of all UI states
```

---

### Phase 7: Performance Testing (Web Scraping MCP)

**Objective**: Load test and analyze image processing performance

**Performance Test Plan**:

```yaml
Performance Test Scenarios:

1. Load Test: Concurrent Upload
   - Description: Test system under concurrent upload load
   - Users: 100 concurrent
   - Duration: 10 minutes
   - Ramp-up: 2 minutes
   - Expected Results:
     - 95th percentile response time < 5 seconds
     - Error rate < 1%
     - Throughput > 100 images/minute

2. Spike Test: Sudden Traffic Increase
   - Description: Simulate sudden traffic spike
   - Initial users: 50
   - Spike to: 500 users in 1 minute
   - Duration: 10 minutes
   - Expected Results:
     - System recovers within 2 minutes
     - No data loss
     - Graceful degradation

3. Stress Test: Maximum Capacity
   - Description: Find breaking point of system
   - Incremental increase: +50 users every 2 minutes
   - Continue until failure
   - Expected Results:
     - Identify maximum throughput
     - Document performance degradation curve
     - Verify failure modes are safe

4. Endurance Test: 24-hour Run
   - Description: Test for memory leaks and stability
   - Users: 50 concurrent
   - Duration: 24 hours
   - Measurements: Every 30 minutes
   - Expected Results:
     - Stable response times
     - No memory growth
     - No connection leaks

5. Network Conditions Test:
   - Slow 3G: Latency 100ms, Bandwidth 1.5 Mbps
   - Fast 4G: Latency 10ms, Bandwidth 20 Mbps
   - High Latency: Latency 1000ms, Bandwidth 10 Mbps
```

**Performance Test Script (JMeter-style)**:

```yaml
# test-plan: image-upload-load-test.jmx

Thread Group:
  name: "Upload Users"
  num_threads: 100
  ramp_time: 120
  duration: 600

HTTP Sampler:
  - name: "Upload Image"
    domain: "api.claims-system.com"
    port: 443
    method: "POST"
    path: "/v1/images/upload"
    files:
      - name: "file"
        path: "./test-data/sample-receipt.jpg"
      - name: "claimId"
        value: "${claimId}"
      - name: "documentType"
        value: "RECEIPT"
    
Assertions:
  - Response Code: "202"
  - Response Time: < 5000 ms
  - Response contains: "uploadId"

Listeners:
  - Summary Report
  - Graph Results
  - Response Time Graph
  - Aggregate Report
```

**Performance Metrics to Track**:

```
Metrics Dashboard:

Upload Performance:
  - Average upload time: Target < 2 seconds
  - 95th percentile: Target < 5 seconds
  - 99th percentile: Target < 10 seconds
  - Max file size: 50 MB
  - Throughput: images/minute

Processing Performance:
  - OCR extraction time: Target < 10 seconds
  - Validation time: Target < 1 second
  - Fraud detection time: Target < 5 seconds
  - Total processing time: Target < 30 seconds
  - Queue depth: Target < 100 images

System Resources:
  - CPU usage: < 80%
  - Memory usage: < 85%
  - Disk I/O: < 70%
  - Network bandwidth: < 90%

Error Rates:
  - Upload failures: < 0.1%
  - Processing failures: < 0.5%
  - Timeout errors: < 0.1%
  - System errors: < 0.05%

Database Performance:
  - Query response time: < 100 ms
  - Connection pool availability: > 50%
  - Slow query log: < 1% of queries
```

**MCP Commands**:
```bash
@web-scraping Run load test: 100 concurrent uploads
@web-scraping Analyze response time distribution
@web-scraping Generate performance report
@web-scraping Identify bottlenecks in image processing
@web-scraping Run spike test: 50→500 users
@web-scraping Monitor resource utilization during test
@web-scraping Compare performance vs. baseline
```

---

### Phase 8: Infrastructure as Code (Terraform MCP)

**Objective**: Deploy image processing infrastructure

**Terraform Configuration**:

```hcl
# terraform/main.tf
# SDLC Phase 8: Infrastructure as Code
# Claims Image Processing System Infrastructure

provider "aws" {
  region = var.aws_region
}

# ==================================================
# STORAGE: S3 for Image Storage
# ==================================================

resource "aws_s3_bucket" "claims_images" {
  bucket = "claims-images-${var.environment}"
}

resource "aws_s3_bucket_versioning" "claims_images" {
  bucket = aws_s3_bucket.claims_images.id
  versioning_configuration {
    status = "Enabled"
  }
}

resource "aws_s3_bucket_server_side_encryption_configuration" "claims_images" {
  bucket = aws_s3_bucket.claims_images.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm = "AES256"
    }
  }
}

resource "aws_s3_bucket_public_access_block" "claims_images" {
  bucket = aws_s3_bucket.claims_images.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}

# ==================================================
# DATABASE: PostgreSQL for Metadata
# ==================================================

resource "aws_db_instance" "claims_metadata" {
  identifier     = "claims-metadata-${var.environment}"
  engine         = "postgres"
  engine_version = "14.7"
  instance_class = "db.t3.medium"
  allocated_storage = 100

  db_name  = "claims_db"
  username = var.db_username
  password = var.db_password

  multi_az = true
  storage_encrypted = true
  backup_retention_period = 30
  deletion_protection = true

  skip_final_snapshot = false
  final_snapshot_identifier = "claims-metadata-final-snapshot-${formatdate("YYYY-MM-DD-hhmm", timestamp())}"
}

# ==================================================
# COMPUTE: ECS for Image Processing
# ==================================================

resource "aws_ecs_cluster" "image_processing" {
  name = "image-processing-${var.environment}"
}

resource "aws_ecs_task_definition" "image_processor" {
  family = "image-processor"
  network_mode = "awsvpc"
  requires_compatibilities = ["FARGATE"]
  cpu = "2048"
  memory = "4096"

  container_definitions = jsonencode([{
    name = "image-processor"
    image = "${var.ecr_repository_url}:latest"
    essential = true

    environment = [
      {
        name = "OCR_SERVICE_ENDPOINT"
        value = var.ocr_service_endpoint
      },
      {
        name = "S3_BUCKET"
        value = aws_s3_bucket.claims_images.id
      }
    ]

    logConfiguration = {
      logDriver = "awslogs"
      options = {
        "awslogs-group" = aws_cloudwatch_log_group.ecs_logs.name
        "awslogs-region" = var.aws_region
        "awslogs-stream-prefix" = "ecs"
      }
    }

    portMappings = [{
      containerPort = 8080
      hostPort = 8080
      protocol = "tcp"
    }]
  }])
}

resource "aws_ecs_service" "image_processor" {
  name = "image-processor-service"
  cluster = aws_ecs_cluster.image_processing.id
  task_definition = aws_ecs_task_definition.image_processor.arn
  desired_count = 2
  launch_type = "FARGATE"

  network_configuration {
    subnets = var.private_subnet_ids
    security_groups = [aws_security_group.ecs_tasks.id]
  }

  load_balancer {
    target_group_arn = aws_lb_target_group.app.arn
    container_name = "image-processor"
    container_port = 8080
  }
}

# ==================================================
# QUEUE: SQS for Image Processing Queue
# ==================================================

resource "aws_sqs_queue" "image_processing_queue" {
  name = "claims-image-processing-queue"
  visibility_timeout_seconds = 600
  message_retention_seconds = 1209600
  
  redrive_policy = jsonencode({
    deadLetterTargetArn = aws_sqs_queue.image_processing_dlq.arn
    maxReceiveCount = 3
  })
}

resource "aws_sqs_queue" "image_processing_dlq" {
  name = "claims-image-processing-dlq"
  message_retention_seconds = 1209600
}

# ==================================================
# SEARCH: Elasticsearch for Image Indexing
# ==================================================

resource "aws_elasticsearch_domain" "images" {
  domain_name = "claims-images"
  elasticsearch_version = "7.10"
  instance_type = "t3.small.elasticsearch"
  instance_count = 3

  ebs_enabled = true
  ebs_volume_size = 100
  ebs_volume_type = "gp2"

  encryption_at_rest {
    enabled = true
  }

  node_to_node_encryption {
    enabled = true
  }
}

# ==================================================
# MONITORING: CloudWatch
# ==================================================

resource "aws_cloudwatch_log_group" "ecs_logs" {
  name = "/ecs/image-processing"
  retention_in_days = 30
}

resource "aws_cloudwatch_metric_alarm" "processing_queue_depth" {
  alarm_name = "image-processing-queue-depth"
  comparison_operator = "GreaterThanThreshold"
  evaluation_periods = 2
  metric_name = "ApproximateNumberOfMessagesVisible"
  namespace = "AWS/SQS"
  period = 300
  statistic = "Average"
  threshold = 1000
  alarm_actions = [var.sns_alert_topic]
}

# ==================================================
# OUTPUTS
# ==================================================

output "s3_bucket" {
  value = aws_s3_bucket.claims_images.id
}

output "db_endpoint" {
  value = aws_db_instance.claims_metadata.endpoint
}

output "ecs_cluster_name" {
  value = aws_ecs_cluster.image_processing.name
}

output "queue_url" {
  value = aws_sqs_queue.image_processing_queue.url
}
```

**MCP Commands**:
```bash
@terraform Validate configuration: terraform validate
@terraform Plan infrastructure deployment: terraform plan
@terraform Deploy infrastructure: terraform apply
@terraform Show resource dependencies
@terraform Estimate infrastructure costs
@terraform Generate architecture diagram from Terraform
```

---

### Phase 9: Security Analysis (Security MCP)

**Objective**: Scan for vulnerabilities and ensure compliance

**Security Test Checklist**:

```markdown
## Security Testing Checklist

### Code Security (SAST)

- [ ] **Dependency Scanning**
  - [ ] Check for known vulnerabilities in npm packages
  - [ ] Check for outdated versions
  - [ ] Review transitive dependencies
  - Command: `npm audit`

- [ ] **Secrets Detection**
  - [ ] Scan for hardcoded API keys
  - [ ] Scan for database credentials
  - [ ] Scan for authentication tokens
  - [ ] Scan for AWS credentials
  - Command: `git secrets scan`

- [ ] **Code Quality Security**
  - [ ] Check for SQL injection vulnerabilities
  - [ ] Check for XSS vulnerabilities
  - [ ] Check for unsafe file operations
  - [ ] Check for insecure cryptography
  - Command: `eslint --plugin security`

### Infrastructure Security

- [ ] **S3 Security**
  - [ ] Verify encryption enabled
  - [ ] Verify public access blocked
  - [ ] Verify versioning enabled
  - [ ] Verify logging configured
  - [ ] Verify MFA delete protection

- [ ] **Database Security**
  - [ ] Verify encryption at rest
  - [ ] Verify encryption in transit (TLS)
  - [ ] Verify access controls
  - [ ] Verify backup encryption
  - [ ] Verify audit logging

- [ ] **Network Security**
  - [ ] Verify VPC isolation
  - [ ] Verify security group rules
  - [ ] Verify NACLs configured
  - [ ] Verify VPN/TLS for external access

### API Security

- [ ] **Authentication**
  - [ ] Verify JWT token validation
  - [ ] Verify token expiration
  - [ ] Verify token refresh mechanism
  - [ ] Verify brute force protection

- [ ] **Authorization**
  - [ ] Verify role-based access control (RBAC)
  - [ ] Verify claim ID ownership validation
  - [ ] Verify privilege escalation prevention
  - [ ] Verify resource-level authorization

- [ ] **Input Validation**
  - [ ] Verify file type validation
  - [ ] Verify file size limits
  - [ ] Verify metadata validation
  - [ ] Verify sanitization of extracted text

### Data Security

- [ ] **HIPAA Compliance**
  - [ ] Verify PHI encryption
  - [ ] Verify access logging for PHI
  - [ ] Verify retention policies compliant
  - [ ] Verify breach notification process

- [ ] **PCI DSS Compliance** (if processing payments)
  - [ ] Verify payment data encryption
  - [ ] Verify tokenization
  - [ ] Verify secure deletion

### Application Security

- [ ] **File Upload Security**
  - [ ] Verify file type whitelist
  - [ ] Verify file extension validation
  - [ ] Verify MIME type validation
  - [ ] Verify file content scanning (antivirus)
  - [ ] Verify sandbox execution

- [ ] **OCR Processing Security**
  - [ ] Verify OCR runs in isolated container
  - [ ] Verify resource limits enforced
  - [ ] Verify timeout protection
  - [ ] Verify error handling doesn't leak data

### Compliance & Auditing

- [ ] **Audit Logging**
  - [ ] Verify all uploads logged
  - [ ] Verify all access logged
  - [ ] Verify all changes logged
  - [ ] Verify immutable log storage
  - [ ] Verify 7-year retention

- [ ] **Data Privacy**
  - [ ] Verify GDPR compliance (if EU users)
  - [ ] Verify consent tracking
  - [ ] Verify data deletion capability
  - [ ] Verify data export capability
```

**Sample Security Scan Output**:

```
═══════════════════════════════════════════════════════════
SECURITY SCAN REPORT - Claims Image Processing System
═══════════════════════════════════════════════════════════

Scan Date: 2026-04-19
Repository: insurance-health-claims
Severity: CRITICAL (1), HIGH (3), MEDIUM (5), LOW (12)

───────────────────────────────────────────────────────────
CRITICAL VULNERABILITIES
───────────────────────────────────────────────────────────

[C001] Hardcoded AWS Credentials
  File: src/config/storage.config.ts:15
  Description: AWS access key found in source code
  Recommendation: Use IAM roles or AWS Secrets Manager
  Fix: Remove credential, use environment variables

───────────────────────────────────────────────────────────
HIGH VULNERABILITIES
───────────────────────────────────────────────────────────

[H001] Vulnerable Dependency: lodash 4.17.15
  Package: lodash
  Vulnerability: Prototype Pollution
  CVE: CVE-2021-23337
  Fix: Update to 4.17.21
  Command: npm install lodash@4.17.21

[H002] Missing Input Validation
  File: src/modules/image-upload/upload.validator.ts:42
  Description: File extension not validated in filename
  Risk: Path traversal attack possible
  Fix: Implement strict filename sanitization

[H003] Insufficient CORS Configuration
  File: src/main.ts:8
  Description: CORS allows all origins
  Risk: CSRF attacks, unauthorized API access
  Fix: Restrict to specific origins

───────────────────────────────────────────────────────────
COMPLIANCE ISSUES
───────────────────────────────────────────────────────────

[COMP001] HIPAA: Insufficient Audit Logging
  Description: Not all database operations logged
  Impact: Non-compliance with HIPAA audit requirements
  Fix: Enable database audit logging for all PHI access

[COMP002] Data Retention Policy
  Description: No automatic deletion for expired records
  Impact: Violates GDPR data minimization principle
  Fix: Implement lifecycle policies for S3 and database

───────────────────────────────────────────────────────────
SUMMARY
───────────────────────────────────────────────────────────

Total Issues: 21
Critical: 1 (Fix immediately)
High: 3 (Fix before production)
Medium: 5 (Fix in next sprint)
Low: 12 (Monitor and address)

Security Score: 72/100 (NEEDS IMPROVEMENT)

Recommendations:
1. Fix critical credential exposure immediately
2. Update vulnerable dependencies
3. Implement comprehensive audit logging
4. Strengthen input validation
5. Conduct security code review
```

**MCP Commands**:
```bash
@security Scan code for vulnerabilities
@security Check for exposed secrets
@security Analyze dependencies for CVEs
@security Verify HIPAA compliance
@security Generate security report
@security Recommend security improvements
```

---

### Phase 10: Observability & Monitoring (PostgreSQL MCP)

**Objective**: Monitor and track image processing operations

**Monitoring Database Schema**:

```sql
-- SDLC Phase 10: Observability & Monitoring

CREATE TABLE image_processing_metrics (
  id UUID PRIMARY KEY,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  upload_id VARCHAR(36),
  
  -- Processing metrics
  upload_duration_ms INTEGER,
  ocr_duration_ms INTEGER,
  validation_duration_ms INTEGER,
  fraud_detection_duration_ms INTEGER,
  total_duration_ms INTEGER,
  
  -- Quality metrics
  ocr_confidence DECIMAL(5,2),
  validation_status VARCHAR(20),
  fraud_score DECIMAL(5,2),
  
  -- Resource metrics
  memory_used_mb INTEGER,
  cpu_percent DECIMAL(5,2),
  
  -- Error tracking
  error_code VARCHAR(10),
  error_message TEXT,
  retry_count INTEGER,
  
  INDEX idx_timestamp (timestamp),
  INDEX idx_upload_id (upload_id),
  INDEX idx_error_code (error_code)
);

CREATE TABLE image_audit_log (
  id UUID PRIMARY KEY,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  -- User/context
  user_id VARCHAR(100),
  claim_id VARCHAR(100),
  upload_id VARCHAR(36),
  
  -- Action
  action VARCHAR(50),
  resource_type VARCHAR(50),
  resource_id VARCHAR(100),
  
  -- Details
  old_values JSONB,
  new_values JSONB,
  change_summary TEXT,
  
  -- Security
  ip_address INET,
  user_agent TEXT,
  
  INDEX idx_timestamp (timestamp),
  INDEX idx_user_id (user_id),
  INDEX idx_action (action)
);

CREATE TABLE processing_alerts (
  id UUID PRIMARY KEY,
  timestamp TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  
  -- Alert info
  alert_type VARCHAR(50),
  severity VARCHAR(20),
  title TEXT,
  description TEXT,
  
  -- Metrics
  metric_name VARCHAR(100),
  metric_value DECIMAL(10,2),
  threshold DECIMAL(10,2),
  
  -- Status
  status VARCHAR(20) DEFAULT 'OPEN',
  resolved_at TIMESTAMP,
  resolution_notes TEXT,
  
  INDEX idx_timestamp (timestamp),
  INDEX idx_severity (severity),
  INDEX idx_status (status)
);

-- Dashboard View: Processing Performance
CREATE VIEW image_processing_performance AS
SELECT 
  DATE_TRUNC('hour', timestamp) AS hour,
  COUNT(*) AS total_images,
  AVG(total_duration_ms) AS avg_processing_time_ms,
  PERCENTILE_CONT(0.95) WITHIN GROUP (ORDER BY total_duration_ms) AS p95_processing_time_ms,
  AVG(ocr_confidence) AS avg_ocr_confidence,
  COUNT(CASE WHEN validation_status = 'VALID' THEN 1 END) AS valid_count,
  COUNT(CASE WHEN error_code IS NOT NULL THEN 1 END) AS error_count
FROM image_processing_metrics
GROUP BY hour
ORDER BY hour DESC;

-- Dashboard View: Fraud Alerts
CREATE VIEW fraud_detection_alerts AS
SELECT 
  upload_id,
  timestamp,
  fraud_score,
  validation_status,
  error_message
FROM image_processing_metrics
WHERE fraud_score > 70 OR validation_status = 'INVALID'
ORDER BY timestamp DESC
LIMIT 100;

-- Dashboard View: User Activity
CREATE VIEW user_activity_audit AS
SELECT 
  DATE(timestamp) AS date,
  user_id,
  COUNT(*) AS total_actions,
  COUNT(CASE WHEN action = 'UPLOAD' THEN 1 END) AS uploads,
  COUNT(CASE WHEN action = 'DOWNLOAD' THEN 1 END) AS downloads,
  COUNT(CASE WHEN action = 'VIEW' THEN 1 END) AS views
FROM image_audit_log
GROUP BY DATE(timestamp), user_id
ORDER BY date DESC;
```

**Monitoring Dashboards**:

```yaml
Dashboard: "Image Processing System Health"

Sections:

1. System Overview
   Widgets:
     - Total Images Processed (Today): 1,245
     - Success Rate: 98.5%
     - Avg Processing Time: 12.3 seconds
     - Active Processing Jobs: 45

2. Performance Metrics
   Charts:
     - Processing Time Trend (Last 7 days)
       - X-axis: Time
       - Y-axis: Duration (ms)
       - Target Line: 30 seconds
     
     - OCR Confidence Distribution
       - Histogram of confidence scores
       - Mean: 94.2%
       - Min: 67%
     
     - Processing Time by Document Type
       - Bar chart: Receipt, Bill, Lab Report, Prescription
     
     - Throughput: Images/minute
       - Line chart showing capacity

3. Error & Alerts
   Widgets:
     - Recent Errors (Last 24h)
       - File validation errors: 15
       - OCR failures: 3
       - Fraud detection timeouts: 1
     
     - Alerts (Last 24h)
       - HIGH: Queue depth > 500
       - MEDIUM: OCR confidence < 80% (10 images)
       - LOW: Processing time spike

4. Compliance & Audit
   Widgets:
     - Audit Log Activity (Last 7 days)
       - Total events: 18,456
       - Failed auth attempts: 2
       - Data exports: 5
     
     - Data Retention
       - Total storage: 250 GB
       - Images > 90 days: 45 GB (scheduled for archival)
       - Audit logs retention: 7 years

5. Resource Utilization
   Charts:
     - CPU Usage: 35%
     - Memory Usage: 62%
     - Disk I/O: 28%
     - Network Bandwidth: 15%
     - Database Connections: 42/100
```

**Alert Rules**:

```yaml
Alerts Configuration:

1. Processing Performance Alerts
   - Alert: "Processing Queue Backlog"
     Condition: queue_depth > 500 for 5 minutes
     Severity: HIGH
     Action: Auto-scale processing servers
   
   - Alert: "High Processing Time"
     Condition: avg_processing_time > 60 seconds
     Severity: MEDIUM
     Action: Investigate OCR service
   
   - Alert: "OCR Confidence Low"
     Condition: avg_ocr_confidence < 80% for 10 images
     Severity: LOW
     Action: Check document quality, manual review

2. Error Rate Alerts
   - Alert: "Processing Failure Rate High"
     Condition: error_rate > 5%
     Severity: HIGH
     Action: Page on-call engineer
   
   - Alert: "Upload Failures"
     Condition: upload_failures > 20 in 1 hour
     Severity: MEDIUM
     Action: Check storage/network

3. Security Alerts
   - Alert: "Unauthorized Access Attempt"
     Condition: failed_auth > 10 in 1 hour
     Severity: CRITICAL
     Action: Page security team, review logs
   
   - Alert: "Data Breach Detection"
     Condition: bulk_download > 1000 in 10 minutes
     Severity: CRITICAL
     Action: Immediate investigation

4. Resource Alerts
   - Alert: "Database Connection Pool Exhausted"
     Condition: available_connections < 10
     Severity: CRITICAL
     Action: Restart connection pool
   
   - Alert: "Disk Space Low"
     Condition: available_disk < 20%
     Severity: HIGH
     Action: Expand storage, archive old images

5. Compliance Alerts
   - Alert: "Audit Log Write Failure"
     Condition: Any failure logging to audit table
     Severity: CRITICAL
     Action: Stop processing, investigate
   
   - Alert: "Data Retention Policy Violation"
     Condition: Image older than retention policy exists
     Severity: HIGH
     Action: Manual review, delete if appropriate
```

**MCP Commands**:
```bash
@postgres Query processing metrics: SELECT AVG(total_duration_ms) FROM image_processing_metrics
@postgres Create dashboard: Image Processing Health
@postgres Generate alert rules for system
@postgres Create audit trail for compliance
@postgres Query: "Top 10 slowest images processed"
@postgres Generate compliance report: 30-day summary
@postgres Query: "Fraud score distribution analysis"
```

---

## Detailed Phase Workflows

### Complete Image Upload Workflow

```
┌────────────────────────────────────────────────────────────────────────────┐
│ PHASE 1: PLANNING (GitHub MCP)                                             │
│ Create user stories and acceptance criteria                                │
└────────────────────────────────────────────────────────────────────────────┘
                              ↓
┌────────────────────────────────────────────────────────────────────────────┐
│ PHASE 2: REQUIREMENTS (Filesystem MCP)                                     │
│ Document BRD, functional requirements, non-functional requirements         │
└────────────────────────────────────────────────────────────────────────────┘
                              ↓
┌────────────────────────────────────────────────────────────────────────────┐
│ PHASE 3: DESIGN (Mermaid MCP)                                              │
│ Create architecture diagrams, data flow, sequence diagrams                 │
└────────────────────────────────────────────────────────────────────────────┘
                              ↓
┌────────────────────────────────────────────────────────────────────────────┐
│ PHASE 4: DEVELOPMENT (Codebase Context MCP)                               │
│ Implement controllers, services, validators                                │
└────────────────────────────────────────────────────────────────────────────┘
                              ↓
┌────────────────────────────────────────────────────────────────────────────┐
│ PHASE 5: API DESIGN (Fetch MCP)                                            │
│ Test endpoints, validate responses, performance baseline                   │
└────────────────────────────────────────────────────────────────────────────┘
                              ↓
┌────────────────────────────────────────────────────────────────────────────┐
│ PHASE 6: FUNCTIONAL TESTING (Puppeteer MCP)                               │
│ Test UI flows, upload process, error handling                             │
└────────────────────────────────────────────────────────────────────────────┘
                              ↓
┌────────────────────────────────────────────────────────────────────────────┐
│ PHASE 7: PERFORMANCE TESTING (Web Scraping MCP)                           │
│ Load testing, stress testing, identify bottlenecks                         │
└────────────────────────────────────────────────────────────────────────────┘
                              ↓
┌────────────────────────────────────────────────────────────────────────────┐
│ PHASE 8: INFRASTRUCTURE (Terraform MCP)                                    │
│ Deploy S3, database, compute, queue, monitoring infrastructure             │
└────────────────────────────────────────────────────────────────────────────┘
                              ↓
┌────────────────────────────────────────────────────────────────────────────┐
│ PHASE 9: SECURITY (Security MCP)                                           │
│ Vulnerability scanning, compliance checks, penetration testing             │
└────────────────────────────────────────────────────────────────────────────┘
                              ↓
┌────────────────────────────────────────────────────────────────────────────┐
│ PHASE 10: MONITORING (PostgreSQL MCP)                                      │
│ Deploy monitoring dashboards, alerts, audit logging                        │
└────────────────────────────────────────────────────────────────────────────┘
                              ↓
                    ✅ PRODUCTION READY
```

---

## MCP Command Reference for Image Handling

### Complete Command Map

```bash
# ============================================================
# PHASE 1: PLANNING (GitHub MCP)
# ============================================================

# Create epic for claims image processing
@github Create Epic: "Health Insurance Claims Image Processing System"
@github Set epic label: image-handling

# Create user stories
@github Create Story: "User uploads medical document images"
@github Create Story: "System extracts text from images using OCR"
@github Create Story: "Validate extracted document information"
@github Create Story: "Detect fraud indicators in images"
@github Create Story: "Archive and index processed images"
@github Create Story: "Monitor image processing performance"

# Add acceptance criteria
@github Add criteria: "Support PDF, JPG, PNG formats"
@github Add criteria: "Process images asynchronously"
@github Add criteria: "Return OCR confidence scores"
@github Add criteria: "Calculate fraud risk scores"

# Estimate story points
@github Estimate: 5 points for "User uploads medical document images"
@github Estimate: 8 points for "System extracts text from images using OCR"

# Create sprint
@github Create Sprint: "Claims Image Handling Sprint 1"
@github Add stories to sprint

# ============================================================
# PHASE 2: REQUIREMENTS (Filesystem MCP)
# ============================================================

# Create BRD documents
@filesystem Create file: "docs/claims-images/brd-claims-images.md"
@filesystem Create file: "docs/claims-images/functional-requirements.md"
@filesystem Create file: "docs/claims-images/non-functional-requirements.md"
@filesystem Create file: "docs/claims-images/data-requirements.md"
@filesystem Create file: "docs/claims-images/compliance-requirements.md"

# Create traceability matrix
@filesystem Create file: "docs/claims-images/traceability-matrix.md"
@filesystem Add requirement: IMG-001 to story: "User uploads medical document images"

# ============================================================
# PHASE 3: ARCHITECTURE DESIGN (Mermaid MCP)
# ============================================================

# Create C4 architecture diagram
@mermaid Create C4 Container Diagram: "Claims Image Processing System"

# Create data flow diagram
@mermaid Create Data Flow Diagram: "Image Processing Pipeline"

# Create sequence diagram
@mermaid Create Sequence Diagram: "Image Upload and Processing Flow"

# Create deployment diagram
@mermaid Create Deployment Diagram: "Image Processing Infrastructure on AWS"

# Create ER diagram
@mermaid Create ER Diagram: "Image Metadata Database Schema"

# ============================================================
# PHASE 4: DEVELOPMENT (Codebase Context MCP)
# ============================================================

# Analyze code structure
@codebase Analyze: image-upload module structure
@codebase Analyze: image-processing module dependencies
@codebase Analyze: fraud-detector code quality

# Code quality review
@codebase Review: upload.controller.ts for best practices
@codebase Suggest refactoring: ProcessorService
@codebase Find potential bugs in: ocr.service.ts

# Generate test stubs
@codebase Generate tests for: upload.controller.ts
@codebase Generate tests for: fraud-detector.service.ts

# ============================================================
# PHASE 5: API DESIGN & TESTING (Fetch MCP)
# ============================================================

# Test image upload endpoint
@fetch POST https://api.claims-system.com/v1/images/upload \
  with multipart form-data: file, claimId, documentType

# Test status endpoint
@fetch GET https://api.claims-system.com/v1/images/status/550e8400

# Test results endpoint
@fetch GET https://api.claims-system.com/v1/images/results/550e8400

# Validate API responses
@fetch Validate response against OpenAPI schema
@fetch Test error cases: 400, 413, 500

# Generate API documentation
@fetch Generate documentation from OpenAPI spec

# ============================================================
# PHASE 6: FUNCTIONAL TESTING (Puppeteer MCP)
# ============================================================

# Test image upload UI
@puppeteer Navigate to: https://claims-system.com/portal
@puppeteer Click element: [data-testid="upload-btn"]
@puppeteer Upload file: ./test-data/valid-receipt.jpg
@puppeteer Wait for element: [data-testid="success-msg"]
@puppeteer Take screenshot: upload-success.png

# Test file validation
@puppeteer Upload file: ./test-data/invalid-file.txt
@puppeteer Verify error message: "Invalid file type"

# Test results display
@puppeteer Navigate to: results page
@puppeteer Verify extracted data displayed
@puppeteer Verify OCR confidence score shown

# Test download functionality
@puppeteer Click: [data-testid="download-pdf-btn"]
@puppeteer Verify file download initiated

# Generate accessibility report
@puppeteer Generate accessibility report for upload form

# ============================================================
# PHASE 7: PERFORMANCE TESTING (Web Scraping MCP)
# ============================================================

# Load testing
@web-scraping Run load test: 100 concurrent users uploading images
@web-scraping Ramp up: 2 minutes
@web-scraping Duration: 10 minutes
@web-scraping Assert: 95th percentile response time < 5 seconds
@web-scraping Assert: Error rate < 1%

# Spike testing
@web-scraping Run spike test: 50 → 500 users in 1 minute
@web-scraping Assert: System recovers within 2 minutes

# Stress testing
@web-scraping Run stress test: Increase load until breaking point
@web-scraping Identify maximum throughput: images/minute

# Performance metrics
@web-scraping Analyze: Response time distribution
@web-scraping Identify: Bottlenecks in image processing
@web-scraping Compare: Performance vs. baseline

# Generate report
@web-scraping Generate performance report

# ============================================================
# PHASE 8: INFRASTRUCTURE DEPLOYMENT (Terraform MCP)
# ============================================================

# Validate terraform configuration
@terraform Validate: terraform/main.tf

# Plan infrastructure deployment
@terraform Plan: Image processing infrastructure

# Apply configuration
@terraform Apply: Deploy S3, database, ECS, monitoring

# Show dependencies
@terraform Show: Resource dependencies in configuration

# Estimate costs
@terraform Estimate: Monthly infrastructure costs

# Generate architecture diagram
@terraform Generate: Architecture diagram from Terraform state

# ============================================================
# PHASE 9: SECURITY SCANNING (Security MCP)
# ============================================================

# Scan code for vulnerabilities
@security Scan: /src directory for security issues
@security Check: Vulnerable dependencies
@security Find: Hardcoded secrets
@security Analyze: SQL injection risks
@security Analyze: XSS vulnerabilities

# Compliance scanning
@security Check: HIPAA compliance
@security Check: GDPR compliance
@security Check: PCI DSS compliance (if applicable)

# Infrastructure security
@security Scan: Terraform configurations for security issues
@security Check: S3 bucket security settings
@security Check: Database encryption

# Generate security report
@security Generate: Comprehensive security report
@security Recommend: Security improvements

# ============================================================
# PHASE 10: MONITORING & OBSERVABILITY (PostgreSQL MCP)
# ============================================================

# Create monitoring tables
@postgres Create: image_processing_metrics table
@postgres Create: image_audit_log table
@postgres Create: processing_alerts table

# Create dashboards
@postgres Create: Image Processing Health dashboard
@postgres Create: Fraud Detection Alerts dashboard
@postgres Create: User Activity Audit dashboard

# Query metrics
@postgres Query: "SELECT AVG(total_duration_ms) FROM image_processing_metrics"
@postgres Query: "SELECT * FROM fraud_detection_alerts LIMIT 10"
@postgres Query: "Show processing performance by document type"

# Configure alerts
@postgres Create alert: "Queue depth > 500 for 5 minutes"
@postgres Create alert: "Processing failure rate > 5%"
@postgres Create alert: "Unauthorized access attempts"

# Generate compliance reports
@postgres Generate: 30-day compliance report
@postgres Generate: 7-year audit trail export
```

---

## Deployment Architecture

### High-Level Deployment Flow

```
Development
   ↓
Create feature branch (GitHub)
   ↓
Write code with BRD guidance (Filesystem)
   ↓
Update architecture diagrams (Mermaid)
   ↓
Implement features (Codebase)
   ↓
Test APIs (Fetch)
   ↓
UI testing (Puppeteer)
   ↓
Pull request → Code review
   ↓
Staging Environment
   ↓
Performance test (Web Scraping)
   ↓
Security scan (Security MCP)
   ↓
Deploy infrastructure (Terraform)
   ↓
Setup monitoring (PostgreSQL)
   ↓
Production Environment
   ↓
Monitor & optimize (PostgreSQL + CloudWatch)
   ↓
Handle incidents based on alerts
   ↓
Regular audits & compliance reviews
```

---

## Testing Strategy

### Test Pyramid for Image Handling

```
                    ▲
                   / \
                  /   \  E2E Tests (Puppeteer MCP)
                 /     \ - Full image upload flow
                /       \ - UI interactions
               /         \ - Results verification
              /___________ \
             /             \ Integration Tests (Fetch MCP)
            /               \ - API endpoint testing
           /                 \ - Database operations
          /___________________\ - Service interactions
         /                     \ Unit Tests (Codebase)
        /                       \ - Validator functions
       /                         \ - Processing logic
      /___________________________\ - Security checks

Coverage Goals:
- Unit Tests: 80%+ coverage
- Integration Tests: All API endpoints
- E2E Tests: Critical user workflows
- Security Tests: All input validations
- Performance Tests: Load, stress, spike
```

---

## Implementation Checklist

### Ready to Start Implementation?

- [ ] **Phase 1 - Planning**
  - [ ] All user stories created in GitHub
  - [ ] Acceptance criteria defined
  - [ ] Sprint created and planned
  - [ ] Story points estimated

- [ ] **Phase 2 - Requirements**
  - [ ] BRD document completed
  - [ ] Functional requirements documented
  - [ ] Non-functional requirements documented
  - [ ] Traceability matrix created

- [ ] **Phase 3 - Design**
  - [ ] C4 architecture diagram created
  - [ ] Data flow diagram completed
  - [ ] Sequence diagrams documented
  - [ ] Database schema finalized

- [ ] **Phase 4 - Development**
  - [ ] Project structure created
  - [ ] Controllers implemented
  - [ ] Services implemented
  - [ ] Validators implemented
  - [ ] Error handling in place

- [ ] **Phase 5 - API**
  - [ ] OpenAPI spec defined
  - [ ] Endpoints tested
  - [ ] Error responses validated
  - [ ] API documentation generated

- [ ] **Phase 6 - Functional Testing**
  - [ ] E2E test scripts created
  - [ ] UI flows tested
  - [ ] Error cases tested
  - [ ] Results documented

- [ ] **Phase 7 - Performance**
  - [ ] Load test executed (100 users)
  - [ ] Spike test executed (50→500 users)
  - [ ] Stress test executed (breaking point found)
  - [ ] Performance report generated

- [ ] **Phase 8 - Infrastructure**
  - [ ] Terraform configuration created
  - [ ] S3 bucket configured
  - [ ] Database deployed
  - [ ] Infrastructure validated

- [ ] **Phase 9 - Security**
  - [ ] Dependency scan completed
  - [ ] Secrets scan completed
  - [ ] HIPAA compliance verified
  - [ ] Security report generated

- [ ] **Phase 10 - Monitoring**
  - [ ] Monitoring database created
  - [ ] Dashboards configured
  - [ ] Alerts configured
  - [ ] Audit logging enabled

---

## Conclusion

This SDLC flow provides a comprehensive, MCP-driven approach to developing and deploying a claims image processing system. By following these 10 phases with their corresponding MCP servers, teams can:

✅ **Reduce complexity** through specialized MCP tools for each phase  
✅ **Improve quality** with comprehensive testing and security scanning  
✅ **Accelerate delivery** by automating documentation and testing  
✅ **Ensure compliance** with audit logging and monitoring  
✅ **Maintain consistency** through standardized processes  

**Next Steps:**
1. Use the Phase 1 GitHub MCP commands to create user stories
2. Follow the Phase 2 Filesystem commands to create BRD documents
3. Progress sequentially through all 10 phases
4. Use the command reference for each phase as needed
5. Adapt this flow to your specific project requirements

---

**Document Version**: 1.0  
**Last Updated**: April 19, 2026  
**Status**: Ready for Implementation
