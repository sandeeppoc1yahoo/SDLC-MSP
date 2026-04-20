# Azure Cloud Architecture - Health Insurance Claims Image Processing System

## Mermaid Architecture Diagram

```mermaid
graph TB
    subgraph "Browser Layer"
        CP["👤 Customer Portal"]
        AD["🕵️ Agent Dashboard"]
        AC["⚙️ Admin Console"]
    end

    subgraph "Azure App Service"
        AG["🔗 API Gateway<br/>Express/NestJS"]
        AUTH["🔐 Authentication<br/>Azure AD"]
        CACHE["⚡ Redis Cache<br/>Azure Cache"]
    end

    subgraph "Azure Storage & Blob"
        BLOB["📦 Azure Blob Storage<br/>Image Repository<br/>500GB+ capacity"]
        CDN["🌐 Azure CDN<br/>Image Delivery<br/>Global Distribution"]
    end

    subgraph "Processing Services - Container Instances"
        IMG_PROC["🖼️ Image Processing<br/>Azure Container Instances<br/>- Validation<br/>- Compression<br/>- OCR/Extraction"]
        FRAUD["🚨 Fraud Detection<br/>ML Service<br/>- Scoring<br/>- Classification<br/>- Risk Assessment"]
        NLP["📝 NLP Service<br/>Text Analysis<br/>- Data Extraction<br/>- Entity Recognition<br/>- Classification"]
    end

    subgraph "Azure Database Services"
        COSMOS["📊 CosmosDB<br/>NoSQL<br/>- Documents<br/>- Metadata<br/>- Processing Logs"]
        PSQL["🗄️ PostgreSQL<br/>Analytics Database<br/>- Audit Trail<br/>- User Uploads<br/>- Fraud Metrics"]
        QUEUE["📬 Service Bus Queue<br/>Async Processing<br/>- Image Jobs<br/>- Notifications"]
    end

    subgraph "MCP Servers Integration"
        GITHUB["🐙 GitHub MCP<br/>Planning & CI/CD<br/>- Pull Requests<br/>- Issues & Stories<br/>- Code Review"]
        FILESYSTEM["📁 Filesystem MCP<br/>Requirements Mgmt<br/>- BRD Creation<br/>- Documentation"]
        MERMAID["📐 Mermaid MCP<br/>Design & Diagrams<br/>- Architecture<br/>- Flowcharts<br/>- Sequences"]
        CODEBASE["💻 Codebase MCP<br/>Development<br/>- Code Context<br/>- Refactoring<br/>- Analysis"]
        FETCH["🌐 Fetch MCP<br/>API Testing<br/>- REST Calls<br/>- Integration"]
        PUPPETEER["🎭 Puppeteer MCP<br/>Testing & Screenshots<br/>- E2E Tests<br/>- UI Validation"]
        SCRAPER["🕷️ Web Scraper MCP<br/>Performance Analysis<br/>- Metrics Collection<br/>- Benchmarking"]
        TERRAFORM["🏗️ Terraform MCP<br/>Infrastructure<br/>- IaC Provisioning<br/>- Azure Resources"]
        SECURITY["🔒 Security MCP<br/>Compliance<br/>- Code Scanning<br/>- Vulnerability Check"]
        POSTGRES["🗄️ PostgreSQL MCP<br/>Monitoring<br/>- Analytics Queries<br/>- Reporting"]
    end

    subgraph "Azure Monitoring & Analytics"
        MONITOR["📈 Azure Monitor<br/>- Performance Metrics<br/>- Error Tracking<br/>- Alerting"]
        APPINSIGHTS["🔍 Application Insights<br/>- Request Tracing<br/>- Dependency Analysis<br/>- User Behavior"]
        LOGS["📋 Azure Log Analytics<br/>- Centralized Logging<br/>- Query & Analysis<br/>- Dashboards"]
    end

    subgraph "Security & Networking"
        KEYVAULT["🔑 Azure Key Vault<br/>- API Keys<br/>- Secrets<br/>- Certificates"]
        FIREWALL["🛡️ Azure Firewall<br/>DDoS Protection<br/>WAF Rules"]
        VNET["🌐 Virtual Network<br/>- Private Endpoints<br/>- Network Security<br/>- Subnets"]
    end

    subgraph "Data Pipeline"
        BATCH["⚙️ Batch Processing<br/>Azure Batch<br/>- Large Volume<br/>- Time-based Jobs"]
        ETL["🔄 ETL Pipeline<br/>Data Factory<br/>- Transform<br/>- Load<br/>- Archive"]
    end

    subgraph "External Integrations"
        SLACK["💬 Slack Notifications"]
        EMAIL["📧 SendGrid Email"]
        SMS["📱 Twilio SMS"]
    end

    CP -->|Upload| AG
    AD -->|Query| AG
    AC -->|Manage| AG
    
    AG -->|Authenticate| AUTH
    AG -->|Cache| CACHE
    AG -->|Store| BLOB
    AG -->|Queue| QUEUE
    
    BLOB -->|Deliver| CDN
    
    QUEUE -->|Process| IMG_PROC
    IMG_PROC -->|Analysis| FRAUD
    IMG_PROC -->|Extract| NLP
    
    FRAUD -->|Score| COSMOS
    NLP -->|Data| COSMOS
    IMG_PROC -->|Metadata| COSMOS
    
    COSMOS -->|Sync| PSQL
    PSQL -->|Analytics| POSTGRES
    
    AG -->|Store Secrets| KEYVAULT
    FIREWALL -->|Protect| VNET
    VNET -->|Contains| AG
    
    MONITOR -->|Track| AG
    APPINSIGHTS -->|Monitor| IMG_PROC
    LOGS -->|Aggregate| MONITOR
    
    BATCH -->|Schedule| ETL
    ETL -->|Archive| BLOB
    ETL -->|Report| PSQL
    
    IMG_PROC -->|Alert| SLACK
    FRAUD -->|Notify| EMAIL
    IMG_PROC -->|Status| SMS
    
    GITHUB -.->|Source| AG
    TERRAFORM -.->|Provision| VNET
    MERMAID -.->|Design| MONITOR
    CODEBASE -.->|Develop| IMG_PROC
    FETCH -.->|Test| AG
    PUPPETEER -.->|Validate| CP
    SCRAPER -.->|Analyze| APPINSIGHTS
    SECURITY -.->|Scan| AG
    POSTGRES -.->|Query| PSQL
    FILESYSTEM -.->|Document| GITHUB

    style CP fill:#e3f2fd
    style AD fill:#e3f2fd
    style AC fill:#e3f2fd
    style AG fill:#fff3e0
    style IMG_PROC fill:#f3e5f5
    style FRAUD fill:#f3e5f5
    style NLP fill:#f3e5f5
    style BLOB fill:#e8f5e9
    style PSQL fill:#e8f5e9
    style COSMOS fill:#e8f5e9
    style MONITOR fill:#fce4ec
    style APPINSIGHTS fill:#fce4ec
    style LOGS fill:#fce4ec
```

## Architecture Components Overview

### 1. **Browser Layer** (Client Side)
- **Customer Portal**: Self-service image uploads, claim tracking, document management
- **Agent Dashboard**: Claims processing, document review, fraud flagging
- **Admin Console**: System monitoring, user management, compliance reporting

### 2. **Azure App Service** (API Layer)
- **API Gateway**: Central entry point, rate limiting, request routing
- **Azure AD**: Identity & Access Management, OAuth 2.0, SSO
- **Azure Cache (Redis)**: Session management, query caching, performance optimization

### 3. **Azure Storage & Delivery**
- **Azure Blob Storage**: Scalable image repository (500GB+ capacity)
  - Hierarchical namespace for organization
  - Lifecycle management for cost optimization
  - Replication for disaster recovery
- **Azure CDN**: Global image delivery network
  - Edge caching for low latency
  - Compression for bandwidth savings
  - DDoS protection

### 4. **Processing Services** (Azure Container Instances)
- **Image Processing Service**:
  - Image validation (format, size, quality)
  - Compression & optimization
  - OCR (Optical Character Recognition)
  - Data extraction (claim numbers, dates, amounts)

- **Fraud Detection Service**:
  - Machine Learning-based scoring
  - Anomaly detection
  - Risk classification (Low/Medium/High)
  - Historical pattern matching

- **NLP Service**:
  - Natural Language Processing
  - Entity recognition (names, amounts, dates)
  - Text classification
  - Sentiment analysis

### 5. **Azure Database Services**
- **CosmosDB (NoSQL)**:
  - Document storage (images metadata)
  - High throughput (RU/s scaling)
  - Global distribution support
  - ACID transactions

- **PostgreSQL (Relational)**:
  - Audit trail & compliance logs
  - User upload analytics
  - Fraud metrics & statistics
  - Report generation

- **Service Bus Queue**:
  - Asynchronous job processing
  - Decoupling services
  - Guaranteed delivery
  - Dead-letter handling

### 6. **MCP Servers Integration** (Microservices Context Protocol)
- **GitHub MCP**: CI/CD, version control, pull requests, issue tracking
- **Filesystem MCP**: Requirements documentation, BRD management
- **Mermaid MCP**: Architecture diagrams, sequence flows, design
- **Codebase MCP**: Code analysis, refactoring, context awareness
- **Fetch MCP**: API integration testing, REST validation
- **Puppeteer MCP**: E2E testing, screenshot capture, UI validation
- **Web Scraper MCP**: Performance metrics, benchmarking
- **Terraform MCP**: Infrastructure as Code, Azure resource provisioning
- **Security MCP**: Code scanning, vulnerability detection, compliance
- **PostgreSQL MCP**: Analytics queries, monitoring, reporting

### 7. **Monitoring & Analytics**
- **Azure Monitor**: 
  - Real-time performance metrics
  - Custom dashboards
  - Alerting & notifications
  - Auto-scaling policies

- **Application Insights**:
  - Distributed tracing
  - Dependency analysis
  - Performance counters
  - User analytics

- **Log Analytics**:
  - Centralized log storage
  - KQL (Kusto Query Language) queries
  - Custom workbooks
  - Incident investigation

### 8. **Security & Networking**
- **Azure Key Vault**:
  - Secrets management
  - API key storage
  - Certificate management
  - Encryption key storage

- **Azure Firewall**:
  - DDoS protection
  - WAF (Web Application Firewall) rules
  - Threat intelligence
  - Intrusion detection

- **Virtual Network (VNet)**:
  - Network isolation
  - Private endpoints for databases
  - Network Security Groups (NSG)
  - Service endpoints

### 9. **Data Pipeline**
- **Azure Batch**: 
  - Scheduled batch processing
  - High-volume image processing
  - Cost-effective compute scaling

- **Data Factory**:
  - ETL (Extract, Transform, Load)
  - Data movement & transformation
  - Archive to long-term storage
  - Data lake integration

### 10. **External Integrations**
- **Slack**: Real-time alerts for high-fraud claims
- **SendGrid**: Email notifications for claims status
- **Twilio**: SMS notifications for urgent items

## Deployment Architecture

### Azure Resource Groups
```
Resource Group: Insurance-Claims-RG
├── App Service: claims-api-prod
├── App Service Plan: claims-plan-premium
├── Storage Account: claimsblob
├── Container Registry: claimsregistry
├── CosmosDB Account: claims-cosmos
├── PostgreSQL Server: claims-postgres
├── Redis Cache: claims-redis
├── Key Vault: claims-keyvault
├── Application Insights: claims-insights
├── Virtual Network: claims-vnet
├── Log Analytics Workspace: claims-logs
└── Service Bus Namespace: claims-queue
```

### Scaling Configuration
- **Horizontal Scaling**: Auto-scale App Service (2-10 instances)
- **Database Scaling**: CosmosDB (10,000-100,000 RU/s), PostgreSQL (General Purpose Gen 5+)
- **Storage Scaling**: Blob Storage (unlimited), auto-tiering
- **Processing**: Container Instances (0-50 concurrent)

## High Availability & Disaster Recovery
- **Redundancy**: Zone-redundant storage, cross-region replication
- **Backup**: Automated CosmosDB backups, PostgreSQL point-in-time restore
- **Failover**: Traffic Manager for DNS failover, database replication
- **RTO**: <15 minutes, RPO: <5 minutes

## Security Posture
- **Encryption**: TLS 1.2+ for transport, AES-256 for storage
- **Authentication**: Azure AD, OAuth 2.0, API keys in Key Vault
- **Authorization**: RBAC (Role-Based Access Control)
- **Compliance**: HIPAA, PCI-DSS, SOC 2 Type II
- **Audit**: Azure Audit Logs, Azure Policy compliance tracking

## Cost Optimization
- **Reserved Instances**: 3-year commitment for predictable workloads
- **Spot Instances**: Batch processing with spot VMs (70% discount)
- **Storage Tiers**: Hot/Cool/Archive based on access patterns
- **Database**: Reserved capacity, off-peak scaling
