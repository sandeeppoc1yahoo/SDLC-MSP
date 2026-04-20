# DrawIO MCP - Complete Azure Cloud Architecture
## Health Insurance Claims Image Processing System

## Executive Summary

This document presents the complete architecture for the Health Insurance Claims Image Processing System using **DrawIO MCP** as the primary visual design and diagramming tool. All architecture diagrams, flowcharts, deployment configurations, and system interactions are created and managed through DrawIO MCP.

**Total MCPs in System: 10 (Removing Mermaid, Focusing on DrawIO)**

---

## DrawIO MCP Overview

**DrawIO MCP** is a Model Context Protocol server for creating, managing, and exporting professional-grade architecture diagrams with enterprise-grade features.

### Key Features:
- 🎨 **Visual Drag-and-Drop** editor with Azure service icons
- 📤 **Multiple Export Formats**: PNG (300dpi), SVG, PDF, XML
- 🔗 **Smart Connectors** with auto-routing and relationship management
- 📐 **Template Library** with C4 model, deployment, and architecture patterns
- 👥 **Collaborative Editing** with multi-user support and change tracking
- 🔄 **Version Control Integration** with Git for diagram versioning
- 📊 **Data Binding** for real-time metric updates on diagrams
- 🎯 **Customizable Shapes** with Azure branding and icons

---

## Complete System Architecture - DrawIO Format

```
DrawIO Diagram Structure:
├── Layer 1: Client Applications
│   ├── Customer Portal (React)
│   ├── Agent Dashboard (Vue.js)
│   └── Admin Console (Angular)
│
├── Layer 2: Global Distribution
│   ├── Azure DDoS Protection
│   └── Azure CDN (Edge Caching)
│
├── Layer 3: API Management
│   ├── APIM Gateway (Policies, Auth, Rate Limiting)
│   └── Developer Portal (API Discovery, Subscriptions)
│
├── Layer 4: Container Orchestration
│   ├── AKS Cluster (Multi-zone, 3-20 nodes)
│   ├── Microservices:
│   │   ├── Auth Service (3 replicas)
│   │   ├── API Service (5 replicas)
│   │   ├── Image Processing (10 auto-scale)
│   │   ├── Fraud Detection (3 replicas)
│   │   └── NLP Service (3 replicas)
│   └── Service Mesh (Istio)
│
├── Layer 5: Data Storage
│   ├── Azure Blob Storage (500GB+)
│   ├── Azure SQL (Primary + Read Replica)
│   ├── CosmosDB (NoSQL)
│   └── PostgreSQL (Analytics)
│
├── Layer 6: Cache & Queue
│   ├── Redis Cache
│   └── Service Bus Queue
│
├── Layer 7: Data Pipeline
│   ├── Azure Batch
│   └── Data Factory (ETL)
│
├── Layer 8: Security
│   ├── Key Vault (Secrets)
│   ├── Firewall (DDoS Protection)
│   └── Virtual Network (Isolation)
│
├── Layer 9: Monitoring
│   ├── Azure Monitor
│   ├── Application Insights
│   └── Log Analytics
│
└── Layer 10: MCP Integration
    ├── GitHub MCP
    ├── Filesystem MCP
    ├── DrawIO MCP ← PRIMARY
    ├── Codebase MCP
    ├── Fetch MCP
    ├── Puppeteer MCP
    ├── Web Scraper MCP
    ├── Terraform MCP
    ├── Security MCP
    └── PostgreSQL MCP
```

---

## DrawIO MCP Commands & Integration

### Creating Architecture Diagrams

```bash
# Create main architecture diagram
@drawio Create-Diagram \
  --name="Insurance Claims Complete Architecture" \
  --template="azure-cloud" \
  --format="drawio" \
  --size="8000x6000"

# Add Azure components
@drawio Add-Shape \
  --diagram="Insurance Claims Complete Architecture" \
  --service="Azure DDoS Protection" \
  --icon="azure-ddos" \
  --position="100,100" \
  --size="150x100" \
  --label="🛡️ DDoS"

@drawio Add-Shape \
  --diagram="Insurance Claims Complete Architecture" \
  --service="Azure API Management" \
  --icon="azure-apim" \
  --position="300,100" \
  --size="180x120" \
  --label="📋 APIM Gateway"

@drawio Add-Shape \
  --diagram="Insurance Claims Complete Architecture" \
  --service="Azure Kubernetes Service" \
  --icon="azure-aks" \
  --position="500,100" \
  --size="200x150" \
  --label="☸️ AKS Cluster"

@drawio Add-Shape \
  --diagram="Insurance Claims Complete Architecture" \
  --service="Azure SQL Database" \
  --icon="azure-sql" \
  --position="750,100" \
  --size="180x120" \
  --label="🗄️ Azure SQL"

# Create connections between services
@drawio Add-Connection \
  --diagram="Insurance Claims Complete Architecture" \
  --from="DDoS Protection" \
  --to="APIM Gateway" \
  --type="secure-https" \
  --label="Protected Traffic" \
  --thickness="3" \
  --color="#0078d4"

@drawio Add-Connection \
  --diagram="Insurance Claims Complete Architecture" \
  --from="APIM Gateway" \
  --to="AKS Cluster" \
  --type="internal-api" \
  --label="API Routes" \
  --thickness="2" \
  --color="#107c10"

@drawio Add-Connection \
  --diagram="Insurance Claims Complete Architecture" \
  --from="AKS Cluster" \
  --to="Azure SQL" \
  --type="encrypted" \
  --label="Data Connection" \
  --thickness="2" \
  --color="#9c27b0"

# Apply styling
@drawio Set-Style \
  --diagram="Insurance Claims Complete Architecture" \
  --element="DDoS Protection" \
  --fill-color="#FFF3CD" \
  --border-color="#FF6B6B" \
  --border-width="3" \
  --shadow="true"

@drawio Set-Style \
  --diagram="Insurance Claims Complete Architecture" \
  --element="APIM Gateway" \
  --fill-color="#E3F2FD" \
  --border-color="#1976D2" \
  --border-width="2"

@drawio Set-Style \
  --diagram="Insurance Claims Complete Architecture" \
  --element="AKS Cluster" \
  --fill-color="#F3E5F5" \
  --border-color="#7B1FA2" \
  --border-width="2"

# Create C4 Context Diagram
@drawio Create-Diagram \
  --name="C4-Context-Architecture" \
  --template="c4-context" \
  --format="drawio"

@drawio Add-Shape \
  --diagram="C4-Context-Architecture" \
  --type="person" \
  --label="Insurance Customer" \
  --description="User uploading health documents"

@drawio Add-Shape \
  --diagram="C4-Context-Architecture" \
  --type="system" \
  --label="Claims Processing System" \
  --description="Azure-based image processing"

@drawio Add-Shape \
  --diagram="C4-Context-Architecture" \
  --type="system_external" \
  --label="External Services" \
  --description="Email, SMS, Slack"

# Create Deployment Diagram
@drawio Create-Diagram \
  --name="Deployment-Diagram" \
  --template="deployment" \
  --format="drawio"

@drawio Add-Node \
  --diagram="Deployment-Diagram" \
  --name="Production Environment" \
  --type="cloud-region" \
  --label="Azure East US"

@drawio Add-Node \
  --diagram="Deployment-Diagram" \
  --name="Kubernetes Cluster" \
  --parent="Production Environment" \
  --type="container-platform"

@drawio Add-Node \
  --diagram="Deployment-Diagram" \
  --name="API Pod" \
  --parent="Kubernetes Cluster" \
  --type="container"

# Export diagrams in multiple formats
@drawio Export \
  --diagram="Insurance Claims Complete Architecture" \
  --format="png" \
  --dpi="300" \
  --filename="architecture-hires.png"

@drawio Export \
  --diagram="Insurance Claims Complete Architecture" \
  --format="svg" \
  --filename="architecture-scalable.svg"

@drawio Export \
  --diagram="Insurance Claims Complete Architecture" \
  --format="pdf" \
  --filename="architecture-document.pdf"

# Publish to Git
@drawio Publish-Diagram \
  --diagram="Insurance Claims Complete Architecture" \
  --format="xml" \
  --repository="github.com/sandeeppoc1yahoo/SDLC-MSP" \
  --commit-message="Update architecture with DrawIO MCP - Final design"
  --branch="main"
```

---

## 10 MCPs Integration Architecture

### MCP #1: GitHub MCP (Planning & CICD)
- **Phase**: Phase 1 - Planning
- **Function**: Version control, pull requests, issue tracking, CI/CD pipelines
- **Integration**: Deploy AKS services via GitHub Actions

### MCP #2: Filesystem MCP (Requirements)
- **Phase**: Phase 2 - Requirements
- **Function**: BRD creation, documentation management
- **Integration**: Maintain specifications in Git repository

### MCP #3: DrawIO MCP (Design - PRIMARY) ⭐
- **Phase**: Phase 3 - Design & Architecture
- **Function**: Professional diagram creation and management
- **Features**:
  - Azure service icons and templates
  - C4 model diagrams
  - Deployment architecture visualization
  - System interaction flows
  - Export to PNG/SVG/PDF

### MCP #4: Codebase MCP (Development)
- **Phase**: Phase 4 - Development
- **Function**: Code analysis, refactoring, context awareness
- **Integration**: Analyze microservices code in AKS

### MCP #5: Fetch MCP (API Testing)
- **Phase**: Phase 5 - API Design
- **Function**: REST API testing and validation
- **Integration**: Test APIM endpoints

### MCP #6: Puppeteer MCP (Testing)
- **Phase**: Phase 6 - Testing
- **Function**: E2E testing, UI automation, screenshots
- **Integration**: Browser automation for portal testing

### MCP #7: Web Scraper MCP (Performance)
- **Phase**: Phase 7 - Performance Testing
- **Function**: Metrics collection, benchmarking
- **Integration**: Monitor system performance

### MCP #8: Terraform MCP (Infrastructure)
- **Phase**: Phase 8 - Infrastructure
- **Function**: Infrastructure as Code, resource provisioning
- **Integration**: Deploy Azure resources (AKS, APIM, SQL)

### MCP #9: Security MCP (Compliance)
- **Phase**: Phase 9 - Security & Compliance
- **Function**: Code scanning, vulnerability detection
- **Integration**: SAST/DAST on microservices

### MCP #10: PostgreSQL MCP (Monitoring)
- **Phase**: Phase 10 - Monitoring & Observability
- **Function**: Analytics queries, performance monitoring
- **Integration**: Query audit logs and metrics

---

## DrawIO Diagram Types & Use Cases

### 1. Architecture Diagram (System-Level)
**Use**: Overview of all major components and their connections

```
Format: Grid layout with grouped components
Layers:
- Clients → CDN → APIM → Services → Databases
Colors: 
- Blue (APIM), Purple (AKS), Green (Storage)
Connectors: Colored by traffic type
```

### 2. C4 Context Diagram
**Use**: High-level system context for stakeholders

```
Level 1 Context:
- Users (Customers, Agents, Admins)
- System (Claims Processing Platform)
- External Systems (Email, SMS, Slack)
- Relationships and data flows
```

### 3. Container Diagram (C4-Level 2)
**Use**: Major containers/applications within system

```
Containers:
- Frontend Applications (React, Vue.js, Angular)
- API Gateway (APIM)
- Microservices (Auth, API, Processing, Fraud, NLP)
- Databases (SQL, CosmosDB, PostgreSQL)
- Queue (Service Bus)
```

### 4. Component Diagram (C4-Level 3)
**Use**: Internal structure of containers

```
API Service Components:
- Request Handler
- Authentication Module
- Business Logic
- Database Access Layer
- Cache Manager
```

### 5. Deployment Diagram
**Use**: Physical deployment and runtime environments

```
Deployment nodes:
- Azure Region (East US)
  - AKS Cluster
    - Kubernetes Nodes (3-20)
      - Pods (Microservices)
- Database Servers (SQL, CosmosDB)
- Storage Accounts (Blob)
```

### 6. Sequence Diagram
**Use**: Interaction flows between components

```
Example: Image Upload Flow
Customer Portal → APIM → API Service → Image Processing → Blob Storage
     ↓            ↓          ↓               ↓                 ↓
  Upload      Validate    Route         Process           Store
  Request     Policy      Request       Image             Data
```

### 7. State Machine Diagram
**Use**: Claim status transitions

```
States:
DRAFT → SUBMITTED → UNDER_REVIEW → [APPROVED / REJECTED] → CLOSED

Transitions:
- User actions (Submit, Edit)
- Agent actions (Approve, Reject, Request Info)
- System actions (Auto-expire, Archive)
```

### 8. Data Flow Diagram (DFD)
**Use**: Data movement through system

```
Sources → Processing → Storage → Analytics → Reports

Data elements:
- Documents
- Fraud Scores
- Processing Metrics
- Audit Logs
```

---

## DrawIO Styling Guide

### Color Scheme
```
Primary (Blue): #0078d4 - API Management, Network
Secondary (Purple): #9c27b0 - Compute, Services
Success (Green): #107c10 - Storage, Data
Warning (Orange): #ff8c00 - Cache, Queue
Critical (Red): #ff6b6b - Security, Errors
```

### Component Styling
```
API Components:
- Fill: Light Blue (#E3F2FD)
- Border: Dark Blue (#0078d4)
- Width: 3px
- Shadow: Yes

Compute Components:
- Fill: Light Purple (#F3E5F5)
- Border: Dark Purple (#7B1FA2)
- Width: 2px
- Shadow: Yes

Storage Components:
- Fill: Light Green (#E8F5E9)
- Border: Dark Green (#2E7D32)
- Width: 2px
- Shadow: No
```

### Connector Styling
```
Secure Traffic: 
- Color: Green (#107c10)
- Style: Solid
- Arrow: Standard
- Label: HTTPS

Internal API:
- Color: Blue (#0078d4)
- Style: Dashed
- Arrow: Standard
- Label: REST/gRPC

Encrypted Data:
- Color: Purple (#9c27b0)
- Style: Solid
- Arrow: Thick
- Label: TLS 1.2+
```

---

## DrawIO Export & Publishing

### Export Formats

**1. PNG (300 DPI)**
- Use: Documentation, presentations, web
- Command: `@drawio Export --format="png" --dpi="300"`
- File size: ~500KB per diagram

**2. SVG (Scalable)**
- Use: Web display, responsive design
- Command: `@drawio Export --format="svg"`
- Advantage: Infinitely scalable, small file size

**3. PDF**
- Use: Printed documents, formal reports
- Command: `@drawio Export --format="pdf"`
- Includes: All diagram details, metadata

**4. XML (DrawIO Native)**
- Use: Version control, Git tracking
- Command: `@drawio Export --format="xml"`
- Advantage: Human-readable, diff-able with Git

### Publishing Workflow
```
1. Create Diagram in DrawIO MCP
   ↓
2. Apply Styling & Colors
   ↓
3. Export to Multiple Formats (PNG, SVG, PDF, XML)
   ↓
4. Commit XML to Git (Version Control)
   ↓
5. Include PNG in Documentation
   ↓
6. Publish PDF in Reports
```

---

## Integration with SDLC Phases

### Phase 1: Planning (GitHub MCP)
- Use GitHub for issue creation
- Link to DrawIO diagrams in issues
- Track architecture decisions

### Phase 2: Requirements (Filesystem MCP)
- Document BRD with DrawIO context diagrams
- Create deployment diagrams

### Phase 3: Design (DrawIO MCP) ⭐ PRIMARY
- **C4 Model Diagrams** (Context, Container, Component)
- **Deployment Architecture** (AKS, APIM, SQL)
- **System Interactions** (Sequence diagrams)
- **Data Flow** (DFD)
- **Export all formats** for stakeholder review

### Phase 4: Development (Codebase MCP)
- Reference component diagrams during coding
- Use DrawIO for API documentation

### Phase 5: API Design (Fetch MCP)
- Create API interaction diagrams
- Export as documentation

### Phase 6: Testing (Puppeteer MCP)
- Screenshot UI from portal tests
- Embed in test reports

### Phase 7: Performance (Web Scraper MCP)
- Overlay performance metrics on architecture
- Create bottleneck visualizations

### Phase 8: Infrastructure (Terraform MCP)
- DrawIO deployment diagrams drive Terraform code
- Validate infrastructure matches design

### Phase 9: Security (Security MCP)
- Add security zones to architecture diagrams
- Highlight encryption points

### Phase 10: Monitoring (PostgreSQL MCP)
- Create monitoring dashboard diagrams
- Update architecture with live metrics

---

## Cost Breakdown

| Service | Monthly Cost | Notes |
|---------|-------------|-------|
| DrawIO MCP | Included* | Open-source, no licensing |
| Azure APIM | $600-2000 | Standard tier with 2 units |
| AKS | $2000-4000 | 3-20 node cluster, compute costs |
| Azure SQL | $1500-3000 | Business Critical tier, 8 vCores |
| Storage (Blob) | $200-500 | 500GB+ images, tiered pricing |
| Networking | $500-1000 | APIM, VPN, CDN |
| Monitoring | $300-600 | Monitor, Insights, Logs |
| **Total** | **~$8,500/mo** | Production environment |

---

## Security & Compliance

### Data Protection
- All diagrams stored in Git (version controlled)
- XML format allows audit trails
- Can be encrypted in transit and at rest

### Access Control
- DrawIO diagrams in private Git repository
- Role-based access via GitHub Teams
- Export control for sensitive diagrams

### Compliance
- HIPAA compliant infrastructure (documented in diagrams)
- PCI-DSS data flow visualization
- Audit trail of diagram changes

---

## Performance Metrics

| Metric | Target | Monitoring |
|--------|--------|-----------|
| APIM Response Time | <200ms P50 | Azure Monitor |
| AKS Pod Startup | <30s | Kubernetes metrics |
| SQL Query Performance | <100ms | Query Store |
| Diagram Export Time | <5s | DrawIO metrics |
| Diagram Load Time | <2s | Browser performance |

---

## Next Steps & Roadmap

### Immediate (Week 1)
✅ Remove Mermaid MCP from all files  
✅ Update to 10 MCPs (DrawIO as primary visual tool)  
✅ Create comprehensive DrawIO architecture diagrams  

### Short-term (Month 1)
- [ ] Generate all C4 model diagrams (Context, Container, Component)
- [ ] Create deployment topology diagrams
- [ ] Export to PNG/SVG/PDF for documentation
- [ ] Integrate DrawIO diagrams into README

### Medium-term (Month 2-3)
- [ ] Setup automated diagram generation
- [ ] Create monitoring dashboard overlay
- [ ] Implement real-time metric updates on diagrams
- [ ] Establish diagram review process

### Long-term (Quarter 2)
- [ ] AI-powered diagram optimization
- [ ] Diagram-driven infrastructure provisioning
- [ ] Live architecture visualization dashboard
- [ ] Compliance report generation

