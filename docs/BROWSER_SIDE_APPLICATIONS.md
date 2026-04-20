# Browser-Side Running Applications - Claims Image Processing System

**Document Created**: April 20, 2026  
**Based On**: CLAIMS_IMAGES_SDLC_FLOW.md  
**Purpose**: Define all browser-side applications and their runtime components

---

## 📱 Overview - Browser-Side Application Architecture

The Claims Image Processing System consists of multiple **browser-based applications** that work together to provide the complete user interface for claims image handling.

```
┌─────────────────────────────────────────────────────────────────────────┐
│                    BROWSER-SIDE APPLICATIONS LAYER                       │
├─────────────────────────────────────────────────────────────────────────┤
│                                                                           │
│  ┌──────────────────┐  ┌──────────────────┐  ┌──────────────────┐      │
│  │  Portal Frontend │  │  Agent Dashboard │  │  Admin Console   │      │
│  │  (React/Vue.js)  │  │  (React/Angular) │  │  (React/Vue.js)  │      │
│  └──────────────────┘  └──────────────────┘  └──────────────────┘      │
│         ↓                      ↓                       ↓                  │
│  ┌─────────────────────────────────────────────────────────────────┐    │
│  │            BROWSER RUNTIME / DOM / JavaScript                   │    │
│  │    - Service Workers (offline support)                          │    │
│  │    - Local Storage (file staging)                               │    │
│  │    - Session Storage (auth tokens)                              │    │
│  │    - IndexedDB (metadata cache)                                 │    │
│  │    - Fetch API (HTTP requests)                                  │    │
│  └─────────────────────────────────────────────────────────────────┘    │
│         ↓                                                                 │
│  ┌─────────────────────────────────────────────────────────────────┐    │
│  │            SHARED BROWSER COMPONENTS                            │    │
│  │  - Image Viewer Component                                       │    │
│  │  - Upload Widget                                                │    │
│  │  - Progress Indicator                                           │    │
│  │  - Results Display Component                                    │    │
│  │  - Fraud Alert Display                                          │    │
│  └─────────────────────────────────────────────────────────────────┘    │
│         ↓                                                                 │
└─────────────────────────────────────────────────────────────────────────┘
         ↓
    REST API Gateway → Backend Services
```

---

## 🏢 Application 1: Customer Portal Frontend

### Purpose
Web application for customers to upload, track, and download their claim documents

### Technology Stack
```yaml
Frontend Framework:
  - React 18+ OR Vue.js 3+
  - TypeScript for type safety
  - Vite/Webpack for bundling

State Management:
  - Redux Toolkit OR Pinia (Vue)
  - React Query for API calls

UI Components:
  - Material-UI / Tailwind CSS
  - React Hook Form for forms
  - React Hot Toast for notifications

File Handling:
  - React-Dropzone for drag-and-drop
  - Browser File API
  - Blob handling for large files

APIs:
  - Fetch API / Axios HTTP client
  - WebSocket for real-time progress
  - Service Workers for offline capability
```

### Key Running Components

```typescript
// src/pages/CustomerPortal.tsx
// BROWSER-SIDE: Running Application #1

import React, { useState, useCallback } from 'react';
import { useQuery, useMutation } from '@tanstack/react-query';
import ImageUploadWidget from '@/components/ImageUploadWidget';
import ProcessingProgressBar from '@/components/ProcessingProgressBar';
import ResultsDisplay from '@/components/ResultsDisplay';

/**
 * BROWSER-SIDE APPLICATION 1: Customer Portal Frontend
 * Running in: User's web browser (Chrome, Firefox, Safari, Edge)
 * Deployed on: AWS CloudFront CDN (static assets)
 * 
 * User Journey:
 * 1. Customer logs in with credentials
 * 2. Navigates to "Upload Documents" page
 * 3. Selects images from device
 * 4. Images upload to S3 via API
 * 5. Tracks processing progress in real-time
 * 6. Views OCR results and validation status
 * 7. Downloads processed report as PDF
 */

export const CustomerPortal: React.FC = () => {
  const [uploadedImages, setUploadedImages] = useState<File[]>([]);
  const [processingIds, setProcessingIds] = useState<string[]>([]);

  // Query: Get current user's claims
  const { data: claimsData } = useQuery({
    queryKey: ['user-claims'],
    queryFn: () => fetch('/api/claims').then(r => r.json()),
  });

  // Mutation: Upload image
  const uploadMutation = useMutation({
    mutationFn: (file: File) => {
      const formData = new FormData();
      formData.append('file', file);
      formData.append('claimId', claimsData?.activeClaimId);
      
      return fetch('/api/images/upload', {
        method: 'POST',
        body: formData,
      }).then(r => r.json());
    },
    onSuccess: (data) => {
      setProcessingIds([...processingIds, data.uploadId]);
      // Real-time update via WebSocket
      subscribeToProgress(data.uploadId);
    },
  });

  const handleFilesSelected = useCallback((files: File[]) => {
    setUploadedImages(files);
    files.forEach(file => {
      uploadMutation.mutate(file);
    });
  }, [uploadMutation]);

  return (
    <div className="customer-portal">
      <header>
        <h1>Claims Document Upload</h1>
        <div className="user-info">
          {/* Display logged-in user info */}
        </div>
      </header>

      <main>
        {/* Component 1: Upload Widget */}
        <ImageUploadWidget
          onFilesSelected={handleFilesSelected}
          maxFileSize={50 * 1024 * 1024}
          acceptedFormats={['pdf', 'jpg', 'jpeg', 'png']}
        />

        {/* Component 2: Processing Status */}
        <div className="processing-list">
          {processingIds.map(uploadId => (
            <ProcessingProgressBar key={uploadId} uploadId={uploadId} />
          ))}
        </div>

        {/* Component 3: Results Display */}
        <div className="results-section">
          {processingIds.map(uploadId => (
            <ResultsDisplay key={uploadId} uploadId={uploadId} />
          ))}
        </div>
      </main>

      <footer>
        {/* Footer information */}
      </footer>
    </div>
  );
};

// BROWSER RUNTIME FEATURES USED:
// ✅ Browser File API - Access uploaded files
// ✅ Fetch API - Send HTTP requests
// ✅ Service Worker - Progress tracking
// ✅ Local Storage - Save draft uploads
// ✅ IndexedDB - Cache processing results
// ✅ DOM Manipulation - Update UI in real-time
```

### File Structure
```
src/
├── pages/
│   ├── CustomerPortal.tsx          # Main customer page
│   ├── DocumentUploadPage.tsx       # Upload interface
│   ├── ProcessingStatusPage.tsx     # Track progress
│   ├── ResultsPage.tsx              # View results
│   └── DownloadPage.tsx             # Download report
│
├── components/
│   ├── ImageUploadWidget.tsx        # Drag-drop upload
│   ├── ProcessingProgressBar.tsx    # Progress indicator
│   ├── ResultsDisplay.tsx           # Show OCR results
│   ├── FraudAlertDisplay.tsx        # Fraud indicators
│   ├── ImageViewer.tsx              # Display images
│   └── MetadataForm.tsx             # Claim metadata
│
├── services/
│   ├── api.service.ts               # API client
│   ├── storage.service.ts           # Local storage
│   ├── websocket.service.ts         # Real-time updates
│   └── auth.service.ts              # Authentication
│
├── hooks/
│   ├── useUploadImage.ts            # Upload hook
│   ├── useProcessingStatus.ts       # Status polling
│   ├── useImageResults.ts           # Results fetching
│   └── useWebSocket.ts              # WebSocket connection
│
└── utils/
    ├── file-validators.ts            # File validation
    ├── image-compressor.ts           # Client-side compression
    └── constants.ts                  # App constants
```

### Running Features
- ✅ Real-time file upload progress
- ✅ File validation before upload
- ✅ Drag & drop interface
- ✅ WebSocket real-time status updates
- ✅ Offline support with Service Workers
- ✅ Local caching of results
- ✅ Responsive mobile UI

---

## 👨‍💼 Application 2: Claims Agent Dashboard

### Purpose
Web application for insurance agents to review claims and manage document processing

### Technology Stack
```yaml
Framework: React 18+ / Angular 14+
UI Library: Material-UI or PrimeNG
Charts: Chart.js or D3.js for analytics
Real-time: Socket.io or WebSocket
State: Redux or NgRx
```

### Key Running Components

```typescript
// src/pages/AgentDashboard.tsx
// BROWSER-SIDE: Running Application #2

import React, { useEffect, useState } from 'react';
import { useSocket } from '@/hooks/useSocket';
import ClaimsTable from '@/components/ClaimsTable';
import ClaimDetailsPanel from '@/components/ClaimDetailsPanel';
import DocumentGallery from '@/components/DocumentGallery';
import FraudScoreChart from '@/components/FraudScoreChart';

/**
 * BROWSER-SIDE APPLICATION 2: Claims Agent Dashboard
 * Running in: Agent's web browser
 * Deployed on: AWS CloudFront CDN
 * 
 * Agent Workflow:
 * 1. Agent logs in with AD credentials
 * 2. Views list of assigned claims
 * 3. Opens claim to review documents
 * 4. Views OCR extraction results
 * 5. Reviews fraud score and indicators
 * 6. Approves or requests more info
 * 7. Updates claim status
 */

export const AgentDashboard: React.FC = () => {
  const [selectedClaim, setSelectedClaim] = useState<string | null>(null);
  const [claimsData, setClaimsData] = useState([]);
  
  // Real-time updates via WebSocket
  const socket = useSocket('wss://api.claims-system.com/agent-updates');

  useEffect(() => {
    // Subscribe to claim updates
    socket.on('claim-updated', (update) => {
      setClaimsData(prev => 
        prev.map(claim => 
          claim.id === update.id ? { ...claim, ...update } : claim
        )
      );
    });

    // Subscribe to document processed
    socket.on('document-processed', (data) => {
      console.log('Document processed:', data);
      // Refresh claim details
      fetchClaimDetails(selectedClaim);
    });

    return () => socket.disconnect();
  }, [socket, selectedClaim]);

  return (
    <div className="agent-dashboard">
      <header className="dashboard-header">
        <h1>Claims Management Dashboard</h1>
        <div className="agent-info">
          {/* Agent profile and quick stats */}
        </div>
      </header>

      <div className="dashboard-layout">
        {/* LEFT PANEL: Claims List */}
        <aside className="claims-list-panel">
          <div className="search-filter">
            {/* Search and filter controls */}
          </div>
          <ClaimsTable 
            claims={claimsData}
            onSelectClaim={setSelectedClaim}
            selectedClaimId={selectedClaim}
          />
        </aside>

        {/* CENTER PANEL: Claim Details & Documents */}
        <main className="claim-details-panel">
          {selectedClaim && (
            <>
              <ClaimDetailsPanel claimId={selectedClaim} />
              
              {/* Document Gallery */}
              <DocumentGallery claimId={selectedClaim} />
              
              {/* OCR Results */}
              <section className="ocr-results">
                <h3>Extracted Document Information</h3>
                <div className="extracted-data">
                  {/* Display extracted fields and values */}
                </div>
              </section>
            </>
          )}
        </main>

        {/* RIGHT PANEL: Fraud Analysis */}
        <aside className="fraud-analysis-panel">
          {selectedClaim && (
            <>
              <FraudScoreChart claimId={selectedClaim} />
              <div className="fraud-indicators">
                {/* Display fraud score and indicators */}
              </div>
              <div className="agent-actions">
                <button className="btn-approve">Approve Claim</button>
                <button className="btn-request-info">Request More Info</button>
                <button className="btn-flag-fraud">Flag for Review</button>
              </div>
            </>
          )}
        </aside>
      </div>
    </div>
  );
};

// BROWSER RUNTIME FEATURES:
// ✅ WebSocket - Real-time updates
// ✅ Canvas API - Render fraud charts
// ✅ IndexedDB - Cache claim data
// ✅ Fetch API - API communication
// ✅ Local Storage - User preferences
```

### File Structure
```
src/
├── pages/
│   ├── AgentDashboard.tsx           # Main dashboard
│   ├── ClaimDetailsPage.tsx         # Claim view
│   ├── DocumentReviewPage.tsx       # Doc review
│   └── FraudAnalysisPage.tsx        # Fraud review
│
├── components/
│   ├── ClaimsTable.tsx              # Claims list
│   ├── ClaimDetailsPanel.tsx        # Claim info
│   ├── DocumentGallery.tsx          # Image gallery
│   ├── FraudScoreChart.tsx          # Score visualization
│   ├── DocumentComparison.tsx       # Side-by-side view
│   └── ApprovalWorkflow.tsx         # Action buttons
│
├── services/
│   ├── agent-api.service.ts         # Agent API
│   ├── websocket.service.ts         # Real-time
│   └── audit.service.ts             # Audit logging
│
└── hooks/
    ├── useClaimDetails.ts           # Fetch claim
    ├── useDocumentProcessing.ts     # Track processing
    └── useRealTimeUpdates.ts        # WebSocket hook
```

### Running Features
- ✅ Real-time claim status updates
- ✅ Live document processing notifications
- ✅ Fraud score visualization
- ✅ Multi-document comparison view
- ✅ Approval workflow UI
- ✅ Search and filtering
- ✅ Performance metrics display

---

## ⚙️ Application 3: Admin Console

### Purpose
Web application for system administrators to monitor system health, manage users, and configure settings

### Technology Stack
```yaml
Framework: React + TypeScript or Angular
Admin UI: AdminJS, React-Admin, or custom
Monitoring: Datadog dashboard embedded
Charts: Chart.js, Plotly.js
```

### Key Running Components

```typescript
// src/pages/AdminConsole.tsx
// BROWSER-SIDE: Running Application #3

import React, { useEffect, useState } from 'react';
import SystemHealthMetrics from '@/components/SystemHealthMetrics';
import ProcessingQueueViewer from '@/components/ProcessingQueueViewer';
import UserManagement from '@/components/UserManagement';
import SecurityAuditLog from '@/components/SecurityAuditLog';
import AlertsPanel from '@/components/AlertsPanel';

/**
 * BROWSER-SIDE APPLICATION 3: Admin Console
 * Running in: Admin's web browser
 * Deployed on: AWS CloudFront CDN (restricted access)
 * 
 * Admin Capabilities:
 * 1. Monitor system health metrics
 * 2. View processing queue
 * 3. Manage user accounts
 * 4. Review security audit logs
 * 5. Configure alerts and thresholds
 * 6. Download compliance reports
 * 7. Manage MCP server configurations
 */

export const AdminConsole: React.FC = () => {
  const [metrics, setMetrics] = useState(null);
  const [alerts, setAlerts] = useState([]);

  useEffect(() => {
    // Poll system metrics every 10 seconds
    const metricsInterval = setInterval(async () => {
      const response = await fetch('/api/admin/metrics');
      const data = await response.json();
      setMetrics(data);
    }, 10000);

    return () => clearInterval(metricsInterval);
  }, []);

  return (
    <div className="admin-console">
      <header>
        <h1>Administration Console</h1>
        <div className="admin-toolbar">
          {/* Admin actions */}
        </div>
      </header>

      <div className="admin-grid">
        {/* Section 1: System Health */}
        <section className="system-health">
          <h2>System Health</h2>
          <SystemHealthMetrics metrics={metrics} />
        </section>

        {/* Section 2: Active Alerts */}
        <section className="active-alerts">
          <h2>Active Alerts</h2>
          <AlertsPanel alerts={alerts} />
        </section>

        {/* Section 3: Processing Queue */}
        <section className="queue-status">
          <h2>Image Processing Queue</h2>
          <ProcessingQueueViewer />
        </section>

        {/* Section 4: User Management */}
        <section className="user-management">
          <h2>User Management</h2>
          <UserManagement />
        </section>

        {/* Section 5: Audit Log */}
        <section className="audit-log">
          <h2>Security Audit Log</h2>
          <SecurityAuditLog />
        </section>

        {/* Section 6: Reports */}
        <section className="reports">
          <h2>Compliance Reports</h2>
          <div className="report-options">
            {/* Report download buttons */}
          </div>
        </section>
      </div>
    </div>
  );
};

// BROWSER RUNTIME FEATURES:
// ✅ setInterval/setTimeout - Polling metrics
// ✅ Local Storage - Admin preferences
// ✅ Fetch API - Data retrieval
// ✅ Canvas API - Chart rendering
// ✅ Session Storage - Temporary data
// ✅ WebWorkers - Background metric aggregation (optional)
```

### File Structure
```
src/
├── pages/
│   ├── AdminConsole.tsx             # Main console
│   ├── SystemMonitor.tsx            # Health monitoring
│   ├── UserManager.tsx              # User management
│   ├── AuditLog.tsx                 # Audit viewer
│   └── ReportsPage.tsx              # Report generator
│
├── components/
│   ├── SystemHealthMetrics.tsx      # Health display
│   ├── ProcessingQueueViewer.tsx    # Queue status
│   ├── AlertsPanel.tsx              # Alert list
│   ├── UserTable.tsx                # User management
│   ├── AuditLogTable.tsx            # Audit log
│   └── MetricsChart.tsx             # Performance charts
│
└── services/
    ├── admin-api.service.ts         # Admin API
    └── metrics.service.ts           # Metrics fetching
```

### Running Features
- ✅ Real-time system metrics polling
- ✅ Alert visualization and management
- ✅ Queue depth monitoring
- ✅ User account management
- ✅ Audit log search and filtering
- ✅ Report generation and download
- ✅ Performance dashboard

---

## 🔧 Shared Browser Components (Cross-Application)

### Component 1: Image Upload Widget

```typescript
// src/components/ImageUploadWidget.tsx
/**
 * SHARED COMPONENT: Image Upload Widget
 * Used by: Customer Portal, Agent Dashboard, Admin Console
 * Browser APIs: File API, Blob, FormData, Fetch
 */

import React, { useCallback } from 'react';
import { useDropzone } from 'react-dropzone';

interface ImageUploadWidgetProps {
  onFilesSelected: (files: File[]) => void;
  maxFileSize: number;
  acceptedFormats: string[];
}

export const ImageUploadWidget: React.FC<ImageUploadWidgetProps> = ({
  onFilesSelected,
  maxFileSize,
  acceptedFormats,
}) => {
  const onDrop = useCallback((acceptedFiles: File[]) => {
    // Validate files
    const validFiles = acceptedFiles.filter(file => {
      // Check file size
      if (file.size > maxFileSize) {
        console.error(`File ${file.name} exceeds max size`);
        return false;
      }

      // Check file type
      const extension = file.name.split('.').pop()?.toLowerCase();
      if (!acceptedFormats.includes(extension || '')) {
        console.error(`File ${file.name} has invalid format`);
        return false;
      }

      return true;
    });

    // Client-side compression for images
    if (validFiles.length > 0) {
      compressImages(validFiles).then(onFilesSelected);
    }
  }, [maxFileSize, acceptedFormats, onFilesSelected]);

  const { getRootProps, getInputProps, isDragActive } = useDropzone({
    onDrop,
    accept: {
      'application/pdf': ['.pdf'],
      'image/jpeg': ['.jpg', '.jpeg'],
      'image/png': ['.png'],
    },
  });

  return (
    <div {...getRootProps()} className={`upload-widget ${isDragActive ? 'active' : ''}`}>
      <input {...getInputProps()} />
      <p>Drag images here or click to select</p>
      <p className="file-info">Supported: PDF, JPG, PNG | Max 50MB</p>
    </div>
  );
};

// Browser APIs Used:
// - File API: Access file metadata
// - FileReader: Read file contents
// - Blob: Handle file data
// - Canvas API: Image compression
```

### Component 2: Processing Progress Bar

```typescript
// src/components/ProcessingProgressBar.tsx
/**
 * SHARED COMPONENT: Processing Progress Bar
 * Shows real-time processing stages
 * Browser APIs: WebSocket, Fetch, CSS Animations
 */

import React, { useEffect, useState } from 'react';

interface Stage {
  name: string;
  status: 'pending' | 'processing' | 'complete' | 'error';
  progress: number;
}

interface ProcessingProgressBarProps {
  uploadId: string;
}

export const ProcessingProgressBar: React.FC<ProcessingProgressBarProps> = ({ uploadId }) => {
  const [stages, setStages] = useState<Stage[]>([
    { name: 'Upload', status: 'complete', progress: 100 },
    { name: 'OCR Extraction', status: 'processing', progress: 65 },
    { name: 'Validation', status: 'pending', progress: 0 },
    { name: 'Fraud Detection', status: 'pending', progress: 0 },
    { name: 'Storage', status: 'pending', progress: 0 },
  ]);

  useEffect(() => {
    // WebSocket for real-time updates
    const ws = new WebSocket(`wss://api.claims-system.com/upload/${uploadId}`);

    ws.onmessage = (event) => {
      const update = JSON.parse(event.data);
      setStages(prev =>
        prev.map(stage =>
          stage.name === update.stageName
            ? { ...stage, status: update.status, progress: update.progress }
            : stage
        )
      );
    };

    return () => ws.close();
  }, [uploadId]);

  const totalProgress = Math.round(
    stages.reduce((sum, stage) => sum + stage.progress, 0) / stages.length
  );

  return (
    <div className="progress-container">
      <div className="overall-progress">
        <div className="progress-bar">
          <div
            className="progress-fill"
            style={{ width: `${totalProgress}%` }}
          />
        </div>
        <span className="progress-text">{totalProgress}% Complete</span>
      </div>

      <div className="stages">
        {stages.map(stage => (
          <div key={stage.name} className={`stage ${stage.status}`}>
            <div className="stage-icon">
              {stage.status === 'complete' && '✓'}
              {stage.status === 'processing' && <Spinner />}
              {stage.status === 'error' && '✕'}
            </div>
            <div className="stage-name">{stage.name}</div>
            <div className="stage-progress">{stage.progress}%</div>
          </div>
        ))}
      </div>
    </div>
  );
};

// Browser APIs Used:
// - WebSocket: Real-time updates
// - CSS Animations: Progress bar animation
// - setInterval: Progress polling (fallback)
```

### Component 3: Image Viewer

```typescript
// src/components/ImageViewer.tsx
/**
 * SHARED COMPONENT: Image Viewer
 * Displays images with OCR overlay
 * Browser APIs: Canvas API, Image API, Fetch API
 */

import React, { useEffect, useRef } from 'react';

interface ImageViewerProps {
  imageId: string;
  showOCROverlay: boolean;
}

export const ImageViewer: React.FC<ImageViewerProps> = ({ imageId, showOCROverlay }) => {
  const canvasRef = useRef<HTMLCanvasElement>(null);

  useEffect(() => {
    const loadAndRenderImage = async () => {
      // Fetch image from S3
      const imageResponse = await fetch(`/api/images/${imageId}/download`);
      const imageBlob = await imageResponse.blob();
      const imageUrl = URL.createObjectURL(imageBlob);

      // Create image element
      const img = new Image();
      img.onload = () => {
        const canvas = canvasRef.current;
        if (!canvas) return;

        canvas.width = img.width;
        canvas.height = img.height;

        const ctx = canvas.getContext('2d');
        if (!ctx) return;

        // Draw image on canvas
        ctx.drawImage(img, 0, 0);

        // Optionally draw OCR overlay
        if (showOCROverlay) {
          drawOCROverlay(ctx, imageId);
        }
      };

      img.src = imageUrl;
    };

    loadAndRenderImage();
  }, [imageId, showOCROverlay]);

  return (
    <div className="image-viewer">
      <canvas ref={canvasRef} className="image-canvas" />
    </div>
  );
};

// Browser APIs Used:
// - Canvas API: Render images and overlays
// - Image API: Load images
// - Blob API: Handle image data
// - URL.createObjectURL: Generate blob URLs
```

---

## 🌐 Browser Storage & Caching Strategy

### Local Storage Usage

```typescript
/**
 * Browser-side storage for Claims Image Processing
 */

// User session data
localStorage.setItem('user-session', JSON.stringify({
  userId: '12345',
  token: 'jwt-token-here',
  role: 'customer',
  expiresAt: Date.now() + 3600000,
}));

// User preferences
localStorage.setItem('user-preferences', JSON.stringify({
  theme: 'dark',
  language: 'en',
  defaultClaimId: 'CLM-123',
}));

// Draft uploads
localStorage.setItem('draft-uploads', JSON.stringify([
  {
    uploadId: 'draft-1',
    fileName: 'receipt.jpg',
    fileData: 'blob-url',
    status: 'pending',
    timestamp: Date.now(),
  },
]));
```

### IndexedDB Usage

```typescript
/**
 * IndexedDB for larger data sets (results cache, metadata)
 */

// Initialize IndexedDB
const dbRequest = indexedDB.open('ClaimsImageDB', 1);

dbRequest.onupgradeneeded = (e) => {
  const db = (e.target as IDBOpenDBRequest).result;

  // Object stores
  db.createObjectStore('processingResults', { keyPath: 'uploadId' });
  db.createObjectStore('claimMetadata', { keyPath: 'claimId' });
  db.createObjectStore('ocrCache', { keyPath: 'imageId' });
};

// Store results
const transaction = db.transaction('processingResults', 'readwrite');
const store = transaction.objectStore('processingResults');
store.add({
  uploadId: '550e8400-e29b-41d4',
  results: {
    documentType: 'MEDICAL_RECEIPT',
    extractedData: { amount: '250.00' },
  },
  timestamp: Date.now(),
});
```

### Service Worker Caching

```typescript
/**
 * Service Worker for offline support and caching
 */

// sw.ts - Service Worker registration
self.addEventListener('install', (event) => {
  event.waitUntil(
    caches.open('claims-v1').then((cache) => {
      return cache.addAll([
        '/',
        '/index.html',
        '/styles.css',
        '/app.js',
        '/components/ImageUploadWidget.js',
        '/components/ProcessingProgressBar.js',
      ]);
    })
  );
});

self.addEventListener('fetch', (event) => {
  // Cache-first strategy for static assets
  if (event.request.url.includes('/static/')) {
    event.respondWith(
      caches.match(event.request).then((response) => {
        return response || fetch(event.request);
      })
    );
  }

  // Network-first strategy for API calls
  if (event.request.url.includes('/api/')) {
    event.respondWith(
      fetch(event.request).catch(() => {
        return caches.match(event.request);
      })
    );
  }
});
```

---

## 📊 Real-Time Communication: WebSocket & Server-Sent Events

### WebSocket Implementation

```typescript
/**
 * Real-time progress updates via WebSocket
 */

class ProcessingWebSocketClient {
  private ws: WebSocket;
  private reconnectAttempts = 0;
  private maxReconnectAttempts = 5;

  connect(uploadId: string): Promise<void> {
    return new Promise((resolve, reject) => {
      this.ws = new WebSocket(`wss://api.claims-system.com/progress/${uploadId}`);

      this.ws.onopen = () => {
        console.log('WebSocket connected');
        this.reconnectAttempts = 0;
        resolve();
      };

      this.ws.onmessage = (event) => {
        const progress = JSON.parse(event.data);
        console.log('Progress update:', progress);
        // Update UI with new progress
        window.dispatchEvent(
          new CustomEvent('processing-update', { detail: progress })
        );
      };

      this.ws.onerror = (error) => {
        console.error('WebSocket error:', error);
        reject(error);
      };

      this.ws.onclose = () => {
        console.log('WebSocket closed');
        this.attemptReconnect(uploadId);
      };
    });
  }

  private attemptReconnect(uploadId: string) {
    if (this.reconnectAttempts < this.maxReconnectAttempts) {
      this.reconnectAttempts++;
      const delay = Math.pow(2, this.reconnectAttempts) * 1000;
      setTimeout(() => this.connect(uploadId), delay);
    }
  }

  disconnect() {
    if (this.ws) {
      this.ws.close();
    }
  }
}
```

### Server-Sent Events (SSE) Alternative

```typescript
/**
 * Server-Sent Events for unidirectional real-time updates
 */

class ProcessingSSEClient {
  private eventSource: EventSource;

  connect(uploadId: string): void {
    this.eventSource = new EventSource(`/api/progress/${uploadId}`);

    this.eventSource.onmessage = (event) => {
      const progress = JSON.parse(event.data);
      console.log('Progress:', progress);
      // Update UI
    };

    this.eventSource.addEventListener('stage-complete', (event) => {
      const stage = JSON.parse(event.data);
      console.log('Stage completed:', stage.name);
    });

    this.eventSource.addEventListener('error', () => {
      console.error('SSE connection error');
      this.eventSource.close();
    });
  }

  disconnect(): void {
    this.eventSource.close();
  }
}
```

---

## 🔐 Security - Browser-Side Considerations

### Content Security Policy (CSP)

```html
<!-- index.html -->
<meta http-equiv="Content-Security-Policy" content="
  default-src 'self';
  script-src 'self' 'unsafe-inline' https://cdn.jsdelivr.net;
  style-src 'self' 'unsafe-inline' https://fonts.googleapis.com;
  img-src 'self' data: https:;
  connect-src 'self' https://api.claims-system.com wss://api.claims-system.com;
  font-src 'self' https://fonts.gstatic.com;
  frame-ancestors 'none';
  base-uri 'self';
  form-action 'self';
" />
```

### Token Management

```typescript
/**
 * Secure token storage (avoiding localStorage for auth tokens)
 */

class TokenManager {
  // Store auth token in memory (cleared on page refresh)
  private accessToken: string | null = null;

  // Store refresh token in httpOnly cookie (set by server)
  // Browser automatically includes in API calls
  
  setAccessToken(token: string): void {
    this.accessToken = token;
    // Set expiration timer
    const decoded = JWT_DECODE(token);
    const expiresIn = decoded.exp - Math.floor(Date.now() / 1000);
    setTimeout(() => this.refreshAccessToken(), (expiresIn - 60) * 1000);
  }

  getAccessToken(): string | null {
    return this.accessToken;
  }

  async refreshAccessToken(): Promise<void> {
    const response = await fetch('/api/auth/refresh', {
      method: 'POST',
      credentials: 'include', // Include httpOnly cookies
    });
    const data = await response.json();
    this.setAccessToken(data.accessToken);
  }

  clearTokens(): void {
    this.accessToken = null;
    // Server clears httpOnly cookie via Set-Cookie: auth=; Max-Age=0
  }
}
```

---

## 📈 Performance Optimization - Browser-Side

### Code Splitting & Lazy Loading

```typescript
// src/pages/index.tsx
import React, { Suspense } from 'react';
import { BrowserRouter, Routes, Route } from 'react-router-dom';

// Lazy load routes
const CustomerPortal = React.lazy(() => import('./CustomerPortal'));
const AgentDashboard = React.lazy(() => import('./AgentDashboard'));
const AdminConsole = React.lazy(() => import('./AdminConsole'));

export const App: React.FC = () => (
  <BrowserRouter>
    <Suspense fallback={<LoadingSpinner />}>
      <Routes>
        <Route path="/customer" element={<CustomerPortal />} />
        <Route path="/agent" element={<AgentDashboard />} />
        <Route path="/admin" element={<AdminConsole />} />
      </Routes>
    </Suspense>
  </BrowserRouter>
);
```

### Image Optimization

```typescript
/**
 * Client-side image compression before upload
 */

async function compressImage(file: File): Promise<Blob> {
  return new Promise((resolve) => {
    const reader = new FileReader();
    
    reader.onload = (event) => {
      const img = new Image();
      
      img.onload = () => {
        const canvas = document.createElement('canvas');
        const maxWidth = 2000;
        const maxHeight = 2000;
        
        let width = img.width;
        let height = img.height;

        // Calculate new dimensions
        if (width > height) {
          if (width > maxWidth) {
            height *= maxWidth / width;
            width = maxWidth;
          }
        } else {
          if (height > maxHeight) {
            width *= maxHeight / height;
            height = maxHeight;
          }
        }

        canvas.width = width;
        canvas.height = height;

        const ctx = canvas.getContext('2d');
        ctx?.drawImage(img, 0, 0, width, height);

        // Compress to blob
        canvas.toBlob((blob) => {
          resolve(blob || file);
        }, 'image/jpeg', 0.85); // 85% quality
      };

      img.src = event.target?.result as string;
    };

    reader.readAsDataURL(file);
  });
}
```

---

## 🚀 Running Applications Summary

| Application | Purpose | Users | Browser Features |
|-------------|---------|-------|------------------|
| **Customer Portal** | Upload and track documents | Customers | File API, WebSocket, Local Storage |
| **Agent Dashboard** | Review claims and documents | Insurance Agents | WebSocket, Canvas API, IndexedDB |
| **Admin Console** | System monitoring and management | System Admins | Polling, Local Storage, Charts |

### Key Browser APIs Used Across All Applications

```
✅ File API - File upload and access
✅ Fetch API - HTTP requests
✅ WebSocket API - Real-time communication
✅ Local Storage - User preferences
✅ IndexedDB - Data caching
✅ Service Workers - Offline support
✅ Canvas API - Image rendering and compression
✅ CSS Animations - UI animations
✅ DOM API - DOM manipulation
✅ Geolocation API - (if location-based claims)
✅ Notification API - Browser notifications
✅ XMLHttpRequest - Legacy API support (if needed)
```

---

## 🎯 Next Steps

1. **Set up development environment** with React/Vue.js and build tools
2. **Configure API gateway** to serve frontend applications
3. **Implement authentication** (OAuth 2.0 / OpenID Connect)
4. **Deploy to CloudFront CDN** for global distribution
5. **Enable HTTPS/TLS** for secure communication
6. **Configure CORS** for cross-origin requests
7. **Implement monitoring** for browser performance (e.g., Sentry, DataDog)
8. **Set up CI/CD pipeline** for automated deployments

---

**Document Version**: 1.0  
**Date**: April 20, 2026  
**Status**: Complete & Ready for Development
