# Health Insurance Claims - Core Operations Guide

## 📋 Core Requirements

**Primary Operations:**
1. ✅ **Claims Documents Upload** - Customer uploads insurance documents
2. ✅ **Documents Verification** - System validates uploaded documents  
3. ✅ **Claims Document Download** - Customer/Agent downloads claim documents

---

## 🔄 End-to-End Workflow

```
UPLOAD FLOW
    ↓
Customer Portal
    ↓
Select Documents (PDF, JPG, PNG)
    ↓
File Upload to S3 (encrypted)
    ↓
Confirm Upload Success
    ↓
        VERIFICATION FLOW
            ↓
        Extract Document Content (OCR)
            ↓
        Validate Required Fields
            ↓
        Check Data Completeness
            ↓
        Detect Fraud Indicators
            ↓
        Mark Documents Status (Complete/Pending/Rejected)
            ↓
                DOWNLOAD FLOW
                    ↓
                Customer Requests Claim Documents
                    ↓
                System Retrieves from S3
                    ↓
                Generate Report (all documents + verification status)
                    ↓
                Download as PDF/ZIP
```

---

## 🗂️ Database Schema for Core Operations

### Table: Claims
```sql
CREATE TABLE claims (
  id UUID PRIMARY KEY,
  customer_id VARCHAR(100) NOT NULL,
  policy_number VARCHAR(100) NOT NULL,
  claim_type VARCHAR(50),
  status VARCHAR(20),
  created_at TIMESTAMP,
  updated_at TIMESTAMP,
  documents_count INT,
  verification_status VARCHAR(20)
);
```

### Table: Documents
```sql
CREATE TABLE documents (
  id UUID PRIMARY KEY,
  claim_id UUID REFERENCES claims(id),
  document_type VARCHAR(50),
  original_filename VARCHAR(255),
  s3_path VARCHAR(500),
  file_size_bytes INT,
  upload_timestamp TIMESTAMP,
  verification_status VARCHAR(20),
  extracted_content TEXT,
  validation_errors JSONB,
  fraud_indicators JSONB,
  created_at TIMESTAMP
);
```

### Table: Document_Verification
```sql
CREATE TABLE document_verification (
  id UUID PRIMARY KEY,
  document_id UUID REFERENCES documents(id),
  verification_timestamp TIMESTAMP,
  ocr_confidence DECIMAL(5,2),
  required_fields_found INT,
  required_fields_total INT,
  data_validation_status VARCHAR(20),
  fraud_score DECIMAL(5,2),
  verification_result VARCHAR(20)
);
```

---

## 📤 API Endpoints for Core Operations

### 1. UPLOAD ENDPOINT

**POST** `/api/v1/claims/{claim_id}/documents/upload`

**Request:**
```json
{
  "file": "[binary file data]",
  "document_type": "medical_records|invoice|id_proof|authorization_form",
  "metadata": {
    "document_date": "2026-04-19",
    "provider_name": "Hospital XYZ"
  }
}
```

**Response:**
```json
{
  "document_id": "doc-abc123",
  "claim_id": "claim-xyz789",
  "upload_status": "success",
  "s3_path": "s3://claims-bucket/claims/claim-xyz789/doc-abc123.pdf",
  "file_size": 2500000,
  "upload_timestamp": "2026-04-19T10:30:00Z",
  "next_step": "verification_in_progress"
}
```

---

### 2. VERIFICATION ENDPOINT

**POST** `/api/v1/documents/{document_id}/verify`

**Request:**
```json
{
  "force_verify": false
}
```

**Response:**
```json
{
  "document_id": "doc-abc123",
  "verification_status": "verified|pending|rejected",
  "extraction_summary": {
    "text_extracted": 2500,
    "tables_found": 3,
    "images_found": 5
  },
  "required_fields": {
    "total": 8,
    "found": 8,
    "missing": []
  },
  "data_validation": {
    "status": "valid",
    "errors": []
  },
  "fraud_indicators": {
    "score": 0.15,
    "level": "low",
    "flags": []
  },
  "verification_timestamp": "2026-04-19T10:35:00Z"
}
```

---

### 3. GET CLAIM DOCUMENTS ENDPOINT

**GET** `/api/v1/claims/{claim_id}/documents`

**Query Parameters:**
```
?include_verification=true
&include_extracted_data=true
&format=json|zip
```

**Response:**
```json
{
  "claim_id": "claim-xyz789",
  "total_documents": 4,
  "documents": [
    {
      "document_id": "doc-abc123",
      "document_type": "medical_records",
      "original_filename": "medical_report.pdf",
      "upload_timestamp": "2026-04-19T10:30:00Z",
      "verification_status": "verified",
      "file_size": 2500000,
      "s3_path": "s3://claims-bucket/claims/claim-xyz789/doc-abc123.pdf",
      "extraction_summary": {
        "text_extracted": 2500,
        "key_data": {
          "patient_name": "John Doe",
          "treatment_date": "2026-04-15",
          "amount": 5000
        }
      }
    }
  ]
}
```

---

### 4. DOWNLOAD CLAIM DOCUMENTS ENDPOINT

**GET** `/api/v1/claims/{claim_id}/documents/download`

**Query Parameters:**
```
?format=pdf|zip|json
&include_report=true
```

**Response:**
```
Content-Type: application/zip
Content-Disposition: attachment; filename=claim-xyz789-documents.zip

Returns:
- All original documents
- Verification summary report
- Extracted data in JSON
- Audit trail
```

---

## 🔐 Security for Core Operations

### File Upload Security
```javascript
// Validate file before upload
const validateFile = (file) => {
  const MAX_SIZE = 10 * 1024 * 1024; // 10MB
  const ALLOWED_TYPES = ['application/pdf', 'image/jpeg', 'image/png'];
  const ALLOWED_EXTENSIONS = ['.pdf', '.jpg', '.jpeg', '.png'];
  
  // 1. Check file size
  if (file.size > MAX_SIZE) throw Error('File too large');
  
  // 2. Check MIME type
  if (!ALLOWED_TYPES.includes(file.type)) throw Error('Invalid file type');
  
  // 3. Check extension
  const ext = file.name.substring(file.name.lastIndexOf('.')).toLowerCase();
  if (!ALLOWED_EXTENSIONS.includes(ext)) throw Error('Invalid extension');
  
  // 4. Scan for malware (integrate ClamAV or similar)
  
  return true;
};
```

### Encryption at Rest
```hcl
# Terraform - S3 Encryption
resource "aws_s3_bucket_server_side_encryption_configuration" "claims_bucket" {
  bucket = aws_s3_bucket.claims_documents.id

  rule {
    apply_server_side_encryption_by_default {
      sse_algorithm     = "aws:kms"
      kms_master_key_id = aws_kms_key.claims.arn
    }
    bucket_key_enabled = true
  }
}
```

### Access Control
```sql
-- Audit logging for all downloads
CREATE TABLE document_access_audit (
  id UUID PRIMARY KEY,
  document_id UUID,
  accessed_by VARCHAR(100),
  access_type VARCHAR(20), -- upload, download, view
  access_timestamp TIMESTAMP,
  ip_address VARCHAR(45),
  success BOOLEAN
);
```

---

## 💾 Upload Service Implementation

```typescript
// upload.service.ts
import * as AWS from 'aws-sdk';
import { v4 as uuidv4 } from 'uuid';

export class UploadService {
  private s3 = new AWS.S3();
  private bucket = process.env.CLAIMS_BUCKET;

  async uploadDocument(
    claimId: string,
    file: Express.Multer.File,
    documentType: string
  ) {
    try {
      // 1. Validate file
      this.validateFile(file);

      // 2. Generate unique document ID
      const documentId = uuidv4();
      const fileName = `${claimId}/${documentId}-${file.originalname}`;

      // 3. Encrypt before upload
      const encryptedData = this.encryptData(file.buffer);

      // 4. Upload to S3
      const result = await this.s3.upload({
        Bucket: this.bucket,
        Key: fileName,
        Body: encryptedData,
        ServerSideEncryption: 'aws:kms',
        Metadata: {
          claimId,
          documentType,
          uploadTimestamp: new Date().toISOString(),
          originalName: file.originalname
        }
      }).promise();

      // 5. Save metadata to database
      await this.saveDocumentMetadata({
        documentId,
        claimId,
        documentType,
        s3Path: result.Location,
        fileSize: file.size,
        originalFilename: file.originalname,
        status: 'uploaded'
      });

      return {
        documentId,
        uploadStatus: 'success',
        s3Path: result.Location,
        nextStep: 'verification_pending'
      };
    } catch (error) {
      throw new Error(`Upload failed: ${error.message}`);
    }
  }

  private validateFile(file: Express.Multer.File) {
    const MAX_SIZE = 10 * 1024 * 1024; // 10MB
    const ALLOWED_TYPES = ['application/pdf', 'image/jpeg', 'image/png'];

    if (file.size > MAX_SIZE) throw Error('File exceeds 10MB limit');
    if (!ALLOWED_TYPES.includes(file.mimetype)) throw Error('Invalid file type');
  }

  private encryptData(data: Buffer): Buffer {
    // Use AWS KMS or AES-256
    return data; // simplified
  }

  private async saveDocumentMetadata(metadata: any) {
    // Save to PostgreSQL
  }
}
```

---

## 🔍 Verification Service Implementation

```typescript
// verification.service.ts
import Tesseract from 'tesseract.js';
import { DocumentValidator } from './validators/document.validator';

export class VerificationService {
  async verifyDocument(documentId: string, s3Path: string) {
    try {
      // 1. Download from S3
      const documentData = await this.downloadFromS3(s3Path);

      // 2. Extract text using OCR
      const extractedText = await this.extractTextOCR(documentData);
      const confidence = await this.getOCRConfidence();

      // 3. Validate required fields
      const fieldValidation = DocumentValidator.validateFields(
        extractedText,
        documentType
      );

      // 4. Check data completeness
      const completeness = this.checkCompleteness(fieldValidation);

      // 5. Fraud detection
      const fraudScore = this.detectFraud(extractedText);

      // 6. Generate verification result
      const verificationResult = {
        documentId,
        status: this.determineStatus(
          fieldValidation,
          completeness,
          fraudScore
        ),
        extractedData: extractedText,
        ocrConfidence: confidence,
        fieldValidation,
        fraudScore,
        verificationTimestamp: new Date()
      };

      // 7. Save verification results
      await this.saveVerificationResults(verificationResult);

      return verificationResult;
    } catch (error) {
      throw new Error(`Verification failed: ${error.message}`);
    }
  }

  private async extractTextOCR(documentData: Buffer): Promise<string> {
    const result = await Tesseract.recognize(documentData, 'eng');
    return result.data.text;
  }

  private detectFraud(text: string): number {
    let fraudScore = 0;

    // Check for common fraud indicators
    const suspiciousPatterns = [
      /duplicate|copy|fake|counterfeit/i,
      /expired|invalid|void/i,
      /tampered|altered|modified/i
    ];

    suspiciousPatterns.forEach(pattern => {
      if (pattern.test(text)) fraudScore += 0.25;
    });

    return Math.min(fraudScore, 1.0);
  }

  private determineStatus(
    fieldValidation: any,
    completeness: number,
    fraudScore: number
  ): string {
    if (fraudScore > 0.7) return 'rejected';
    if (completeness < 0.8) return 'pending';
    if (fieldValidation.errors.length > 0) return 'pending';
    return 'verified';
  }
}
```

---

## 📥 Download Service Implementation

```typescript
// download.service.ts
import * as AWS from 'aws-sdk';
import JSZip from 'jszip';

export class DownloadService {
  private s3 = new AWS.S3();

  async generateClaimPackage(
    claimId: string,
    format: 'pdf' | 'zip' | 'json'
  ) {
    try {
      // 1. Get all documents for claim
      const documents = await this.getClaimDocuments(claimId);

      // 2. Retrieve verification status
      const verifications = await this.getVerifications(
        documents.map(d => d.documentId)
      );

      if (format === 'zip') {
        return await this.generateZipPackage(documents, verifications);
      } else if (format === 'pdf') {
        return await this.generatePdfReport(documents, verifications);
      } else {
        return this.generateJsonReport(documents, verifications);
      }
    } catch (error) {
      throw new Error(`Download generation failed: ${error.message}`);
    }
  }

  private async generateZipPackage(
    documents: any[],
    verifications: any[]
  ): Promise<Buffer> {
    const zip = new JSZip();

    // Add all documents
    for (const doc of documents) {
      const data = await this.s3.getObject({
        Bucket: process.env.CLAIMS_BUCKET,
        Key: doc.s3Path
      }).promise();

      zip.file(`documents/${doc.originalFilename}`, data.Body);
    }

    // Add verification summary
    const summary = this.generateSummary(verifications);
    zip.file('verification-summary.json', JSON.stringify(summary, null, 2));

    // Add audit trail
    const auditTrail = await this.getAuditTrail(documents[0].claimId);
    zip.file('audit-trail.json', JSON.stringify(auditTrail, null, 2));

    return zip.generateAsync({ type: 'nodebuffer' });
  }

  private generateSummary(verifications: any[]): object {
    return {
      totalDocuments: verifications.length,
      verifiedDocuments: verifications.filter(v => v.status === 'verified').length,
      pendingDocuments: verifications.filter(v => v.status === 'pending').length,
      rejectedDocuments: verifications.filter(v => v.status === 'rejected').length,
      overallStatus: this.determineOverallStatus(verifications),
      generatedAt: new Date().toISOString(),
      documents: verifications
    };
  }

  private determineOverallStatus(verifications: any[]): string {
    const rejected = verifications.some(v => v.status === 'rejected');
    const pending = verifications.some(v => v.status === 'pending');

    if (rejected) return 'rejected';
    if (pending) return 'pending_review';
    return 'approved';
  }
}
```

---

## 📊 Testing Core Operations

### Test Suite
```typescript
describe('Claims Upload, Verification, Download', () => {
  
  describe('UPLOAD', () => {
    test('Should upload valid PDF document', async () => {
      const file = createMockPdfFile();
      const result = await uploadService.uploadDocument(
        'claim-123',
        file,
        'medical_records'
      );
      
      expect(result.uploadStatus).toBe('success');
      expect(result.documentId).toBeDefined();
      expect(result.s3Path).toContain('s3://');
    });

    test('Should reject file > 10MB', async () => {
      const largeFile = createMockLargeFile(15);
      expect(() => uploadService.validateFile(largeFile))
        .toThrow('File exceeds 10MB');
    });
  });

  describe('VERIFICATION', () => {
    test('Should verify valid document', async () => {
      const result = await verificationService.verifyDocument(
        'doc-123',
        's3://claims/doc-123.pdf'
      );
      
      expect(result.status).toBe('verified');
      expect(result.extractedData).toBeDefined();
      expect(result.fraudScore).toBeLessThan(0.5);
    });

    test('Should flag document with missing fields', async () => {
      const result = await verificationService.verifyDocument(
        'doc-456',
        's3://claims/incomplete.pdf'
      );
      
      expect(result.status).toBe('pending');
      expect(result.fieldValidation.errors).toHaveLength(2);
    });
  });

  describe('DOWNLOAD', () => {
    test('Should generate ZIP package', async () => {
      const buffer = await downloadService.generateClaimPackage(
        'claim-123',
        'zip'
      );
      
      expect(buffer).toBeDefined();
      expect(buffer.length).toBeGreaterThan(0);
    });

    test('Should include all documents in download', async () => {
      const buffer = await downloadService.generateClaimPackage(
        'claim-123',
        'zip'
      );
      
      const zip = await JSZip.loadAsync(buffer);
      const files = Object.keys(zip.files);
      
      expect(files).toContain('verification-summary.json');
      expect(files).toContain('audit-trail.json');
    });
  });
});
```

---

## 🚀 Quick Start Commands

### 1. Upload a Document
```bash
curl -X POST http://localhost:3000/api/v1/claims/claim-xyz789/documents/upload \
  -H "Authorization: Bearer {token}" \
  -F "file=@medical_report.pdf" \
  -F "document_type=medical_records"
```

### 2. Verify Documents
```bash
curl -X POST http://localhost:3000/api/v1/documents/doc-abc123/verify \
  -H "Authorization: Bearer {token}"
```

### 3. Get Claim Documents
```bash
curl -X GET "http://localhost:3000/api/v1/claims/claim-xyz789/documents?include_verification=true" \
  -H "Authorization: Bearer {token}"
```

### 4. Download Claim Package
```bash
curl -X GET "http://localhost:3000/api/v1/claims/claim-xyz789/documents/download?format=zip" \
  -H "Authorization: Bearer {token}" \
  -o claim-xyz789-documents.zip
```

---

## 📁 Folder Structure

```
Insurance-Health-Claims/
├── CLAIMS_OPERATIONS.md (this file)
├── HEALTH_INSURANCE_CLAIMS_IMPLEMENTATION.md (full details)
├── CLAIMS_MCP_COMMANDS.md (MCP commands)
├── CLAIMS_QUICK_START.md (quick reference)
├── config/ (MCP configurations)
├── docs/ (technical documentation)
├── cline_mcp_config.json (master config)
└── README.md (getting started)
```

---

**Start here** → Review this file → Execute commands from CLAIMS_MCP_COMMANDS.md → Build upload/verification/download services
