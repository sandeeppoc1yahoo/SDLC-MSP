# DrawIO + Mermaid MCP - Enhanced Azure Architecture with APIM, AKS, Azure SQL

## Architecture Overview with Enterprise Azure Services

This document integrates DrawIO MCP with the Health Insurance Claims architecture, adding enterprise-grade services:
- **APIM** (Azure API Management) - API governance, throttling, versioning
- **AKS** (Azure Kubernetes Service) - Container orchestration, auto-scaling, service mesh
- **Azure SQL** - Enterprise relational database with HA

## Enhanced Mermaid Diagram with APIM, AKS, Azure SQL

```mermaid
graph TB
    subgraph "Browser Layer"
        CP["👤 Customer Portal<br/>React 18+"]
        AD["🕵️ Agent Dashboard<br/>Vue.js 3"]
        AC["⚙️ Admin Console<br/>Angular"]
    end

    subgraph "CDN & DDoS"
        DDOS["🛡️ Azure DDoS<br/>Protection"]
        CDN["🌐 Azure CDN<br/>Global Distribution"]
    end

    subgraph "API Management Layer - APIM"
        APIM["📋 Azure API Management<br/>- API Gateway<br/>- Rate Limiting<br/>- Versioning<br/>- Developer Portal"]
        APIMPOL["📜 Policies Engine<br/>- Authentication<br/>- Authorization<br/>- Transformation<br/>- Caching"]
    end

    subgraph "Kubernetes Services - AKS"
        AKS["☸️ Azure Kubernetes Service<br/>Multi-zone cluster"]
        INGRESS["🔗 Ingress Controller<br/>Traffic routing"]
        
        subgraph "Microservices Pods"
            AUTH_SVC["🔐 Auth Service<br/>Pod replica: 3"]
            API_SVC["🔗 API Service<br/>Pod replica: 5"]
            IMG_SVC["🖼️ Image Processing<br/>Pod replica: 10"]
            FRAUD_SVC["🚨 Fraud Detection<br/>Pod replica: 3"]
            NLP_SVC["📝 NLP Service<br/>Pod replica: 3"]
        end

        MESH["🕸️ Service Mesh<br/>Istio/Linkerd<br/>- Traffic management<br/>- Security policies<br/>- Observability"]
    end

    subgraph "Storage Layer"
        BLOB["📦 Azure Blob Storage<br/>500GB+ images"]
        QUEUE["📬 Service Bus Queue<br/>Async processing"]
    end

    subgraph "Database Layer"
        APPSQL["🗄️ Azure SQL Database<br/>Primary - Primary Tier<br/>- User data<br/>- Claims info<br/>- Transactions<br/>- HA/DR failover"]
        
        SQLREAD["🗄️ Azure SQL Read Replica<br/>- Analytics queries<br/>- Reporting<br/>- Load distribution"]
        
        COSMOS["📊 CosmosDB<br/>NoSQL<br/>- Document storage<br/>- Global distribution<br/>- Real-time data"]
        
        PSQL["🗄️ PostgreSQL<br/>Analytics<br/>- Audit logs<br/>- User uploads<br/>- Metrics"]
    end

    subgraph "Cache & Sessions"
        REDIS["⚡ Azure Cache<br/>Redis<br/>- Session store<br/>- Query cache<br/>- Real-time data"]
    end

    subgraph "Security & Vault"
        KEYVAULT["🔑 Key Vault<br/>- Secrets<br/>- Certificates<br/>- Encryption keys"]
        VNET["🌐 Virtual Network<br/>Private endpoints<br/>NSG rules"]
    end

    subgraph "Data Processing Pipeline"
        BATCH["⚙️ Azure Batch<br/>Scheduled jobs"]
        DATAFACTORY["🔄 Data Factory<br/>ETL orchestration"]
        SYNAPSE["📊 Synapse Analytics<br/>Big data processing"]
    end

    subgraph "Monitoring & Analytics"
        MONITOR["📈 Azure Monitor<br/>Metrics & alerts"]
        APPINSIGHTS["🔍 Application Insights<br/>Tracing & APM"]
        LOGS["📋 Log Analytics<br/>KQL queries"]
    end

    subgraph "MCP Servers Integration"
        GITHUB["🐙 GitHub MCP<br/>CI/CD"]
        FILESYSTEM["📁 Filesystem MCP<br/>Documentation"]
        MERMAID["📐 Mermaid MCP<br/>Diagrams"]
        DRAWIO["🎨 DrawIO MCP<br/>Visual Design"]
        CODEBASE["💻 Codebase MCP<br/>Development"]
        FETCH["🌐 Fetch MCP<br/>API Testing"]
        PUPPETEER["🎭 Puppeteer MCP<br/>E2E Testing"]
        SCRAPER["🕷️ Web Scraper<br/>Performance"]
        TERRAFORM["🏗️ Terraform MCP<br/>IaC"]
        SECURITY["🔒 Security MCP<br/>Scanning"]
        POSTGRES["🗄️ PostgreSQL MCP<br/>Monitoring"]
    end

    subgraph "Messaging & Notifications"
        SERVICEBUS["📨 Service Bus<br/>Topic/Queue<br/>Publish-Subscribe"]
        SLACK["💬 Slack<br/>Webhooks"]
        EMAIL["📧 SendGrid<br/>Email"]
    end

    CP -->|HTTPS| DDOS
    AD -->|HTTPS| DDOS
    AC -->|HTTPS| DDOS
    
    DDOS -->|DDoS Protected| CDN
    CDN -->|Routes| APIM
    
    APIM -->|Policies| APIMPOL
    APIMPOL -->|Routes| INGRESS
    
    INGRESS -->|Traffic| AKS
    
    AKS -->|Contains| AUTH_SVC
    AKS -->|Contains| API_SVC
    AKS -->|Contains| IMG_SVC
    AKS -->|Contains| FRAUD_SVC
    AKS -->|Contains| NLP_SVC
    
    AUTH_SVC -.->|Mesh| MESH
    API_SVC -.->|Mesh| MESH
    IMG_SVC -.->|Mesh| MESH
    FRAUD_SVC -.->|Mesh| MESH
    NLP_SVC -.->|Mesh| MESH
    
    API_SVC -->|Store| BLOB
    IMG_SVC -->|Queue| QUEUE
    
    QUEUE -->|Trigger| BATCH
    BATCH -->|Process| IMG_SVC
    
    API_SVC -->|Read/Write| APPSQL
    API_SVC -->|Analytics| SQLREAD
    IMG_SVC -->|Metadata| COSMOS
    FRAUD_SVC -->|Data| COSMOS
    
    API_SVC -->|Cache| REDIS
    REDIS -->|Serve| API_SVC
    
    API_SVC -->|Secrets| KEYVAULT
    AKS -->|Networks| VNET
    
    MONITOR -->|Track| AKS
    APPINSIGHTS -->|Monitor| API_SVC
    LOGS -->|Aggregate| MONITOR
    
    DATAFACTORY -->|Schedule| SYNAPSE
    SYNAPSE -->|Analyze| SQLREAD
    SYNAPSE -->|Archive| BLOB
    
    IMG_SVC -->|Publish| SERVICEBUS
    SERVICEBUS -->|Notify| SLACK
    SERVICEBUS -->|Alert| EMAIL
    
    GITHUB -.->|CI/CD| AKS
    TERRAFORM -.->|Provision| VNET
    MERMAID -.->|Design| MONITOR
    DRAWIO -.->|Visual| APPINSIGHTS
    CODEBASE -.->|Code| API_SVC
    FETCH -.->|Test| APIM
    PUPPETEER -.->|Validate| CP
    SECURITY -.->|Scan| AKS
    POSTGRES -.->|Query| PSQL

    style CP fill:#e3f2fd
    style AD fill:#e3f2fd
    style AC fill:#e3f2fd
    style APIM fill:#fff3e0
    style APIMPOL fill:#fff3e0
    style AKS fill:#f3e5f5
    style AUTH_SVC fill:#f3e5f5
    style API_SVC fill:#f3e5f5
    style IMG_SVC fill:#f3e5f5
    style FRAUD_SVC fill:#f3e5f5
    style NLP_SVC fill:#f3e5f5
    style MESH fill:#f3e5f5
    style BLOB fill:#e8f5e9
    style APPSQL fill:#e8f5e9
    style SQLREAD fill:#e8f5e9
    style COSMOS fill:#e8f5e9
    style PSQL fill:#e8f5e9
    style MONITOR fill:#fce4ec
    style APPINSIGHTS fill:#fce4ec
    style LOGS fill:#fce4ec
```

## DrawIO MCP Integration Points

### What is DrawIO MCP?

DrawIO (formerly known as Draw.io) MCP provides programmatic access to create, modify, and manage architecture diagrams. It extends Mermaid capabilities with:

- **Visual Design Capabilities**: Create more styled, production-ready diagrams
- **Custom Shapes**: Import/use custom shape libraries for Azure services
- **Diagram Templates**: Reusable architecture patterns
- **Export Formats**: SVG, PNG, PDF with high quality
- **Collaboration**: Multi-user diagram editing
- **Version Control Integration**: Embed diagrams in Git repositories

### DrawIO Commands for Architecture

```bash
@drawio Create-Diagram: "Healthcare Insurance Claims Architecture"
@drawio Add-Shape: "Azure API Management" --template="APIM"
@drawio Add-Shape: "Azure Kubernetes Service" --template="AKS"
@drawio Add-Shape: "Azure SQL Database" --template="Database"
@drawio Add-Connection: "APIM" -> "AKS" --style="secure"
@drawio Add-Connection: "AKS" -> "Azure SQL" --style="encrypted"
@drawio Export: "Format=PNG" --dpi=300
@drawio Export: "Format=SVG" --quality=high
@drawio Share: "Architecture.drawio" --collaborate=true
```

## Architecture Components

### 1. Azure API Management (APIM)

**Purpose**: Centralized API governance and control

**Features**:
- **API Gateway**: Single entry point for all APIs
- **Developer Portal**: Self-service API discovery and documentation
- **Rate Limiting**: Throttle requests per user/subscription
- **API Versioning**: Support multiple API versions simultaneously
- **Authentication**: OAuth 2.0, JWT, API Key validation
- **Transformation**: Request/response modification policies
- **Monitoring**: API analytics and performance tracking
- **Monetization**: Usage-based billing models

**Configuration Example**:
```xml
<api-management>
  <api name="claims-api" path="/api/v1/claims">
    <operation name="get-claims" method="GET" url-template="/claims/{id}">
      <policy>
        <rate-limit calls="100" renewal-period="60" />
        <cache-store-value key="claim-{id}" duration="300" />
        <authentication-basic username="@(context.Variables["user"])" />
      </policy>
    </operation>
  </api>
</api-management>
```

### 2. Azure Kubernetes Service (AKS)

**Purpose**: Production-grade container orchestration

**Cluster Configuration**:
- **Node Pools**: 
  - System pool (3 nodes: DS2_v2) - Core services
  - Processing pool (5-20 nodes: D4s_v3) - Auto-scaling
  - Analytics pool (2-10 nodes: D8s_v3) - Heavy workloads

**Microservices Architecture**:
```
AKS Cluster Structure:
├── Namespace: production
│   ├── Auth Service (3 replicas)
│   │   └── Deployment: auth-service:v1.2.0
│   │   └── Service: ClusterIP auth-service:8080
│   ├── API Service (5 replicas)
│   │   └── Deployment: api-service:v2.1.0
│   │   └── Service: ClusterIP api-service:3000
│   ├── Image Processing (10 replicas - auto-scaling)
│   │   └── Deployment: image-processor:v1.0.0
│   │   └── StatefulSet for persistent jobs
│   ├── Fraud Detection (3 replicas)
│   │   └── Deployment: fraud-detector:v1.5.0
│   │   └── ML model: /models/fraud-v2.pkl
│   └── NLP Service (3 replicas)
│       └── Deployment: nlp-service:v1.1.0
│       └── NLP models: spaCy, BERT
├── Namespace: monitoring
│   ├── Prometheus
│   ├── Grafana
│   └── Loki
└── Namespace: ingress
    └── Ingress Controller (nginx)
    └── cert-manager
```

**Auto-Scaling Policies**:
```yaml
apiVersion: autoscaling/v2
kind: HorizontalPodAutoscaler
metadata:
  name: api-service-hpa
spec:
  scaleTargetRef:
    apiVersion: apps/v1
    kind: Deployment
    name: api-service
  minReplicas: 5
  maxReplicas: 50
  metrics:
  - type: Resource
    resource:
      name: cpu
      target:
        type: Utilization
        averageUtilization: 70
  - type: Resource
    resource:
      name: memory
      target:
        type: Utilization
        averageUtilization: 80
```

**Service Mesh (Istio)**:
- **Traffic Management**: Canary deployments, circuit breakers
- **Security Policies**: mTLS, authorization policies
- **Observability**: Distributed tracing, metrics collection
- **Rate Limiting**: Fine-grained traffic control

### 3. Azure SQL Database

**Purpose**: Enterprise-grade relational database

**Configuration**:
- **Deployment**: Primary (Business Critical tier) + Read Replica (General Purpose)
- **HA Setup**: Zone-redundant, automatic failover
- **Performance**: Up to 80 vCores, 4TB storage
- **Backup**: Automated daily backups, 35-day retention
- **Encryption**: TDE (Transparent Data Encryption)

**Database Schema**:
```sql
-- Primary Database
CREATE DATABASE ClaimsDB
  ON (
    NAME = claims_data,
    FILENAME = '/var/opt/mssql/data/claims_data.mdf',
    SIZE = 100 GB,
    FILEGROWTH = 10 GB
  )
  LOG ON (
    NAME = claims_log,
    FILENAME = '/var/opt/mssql/log/claims_log.ldf',
    SIZE = 50 GB,
    FILEGROWTH = 5 GB
  );

-- Tables
CREATE TABLE Users (
  user_id INT PRIMARY KEY IDENTITY,
  email NVARCHAR(255) UNIQUE NOT NULL,
  user_type NVARCHAR(50) NOT NULL, -- CUSTOMER, AGENT, ADMIN
  created_at DATETIME2 DEFAULT GETUTCDATE(),
  updated_at DATETIME2 DEFAULT GETUTCDATE()
);

CREATE TABLE Claims (
  claim_id INT PRIMARY KEY IDENTITY,
  user_id INT NOT NULL,
  claim_number NVARCHAR(50) UNIQUE NOT NULL,
  status NVARCHAR(50) NOT NULL, -- DRAFT, SUBMITTED, APPROVED, REJECTED
  total_amount DECIMAL(10, 2),
  created_at DATETIME2 DEFAULT GETUTCDATE(),
  FOREIGN KEY (user_id) REFERENCES Users(user_id)
);

CREATE TABLE Documents (
  document_id INT PRIMARY KEY IDENTITY,
  claim_id INT NOT NULL,
  document_type NVARCHAR(50), -- MEDICAL_RECEIPT, HOSPITAL_BILL, etc.
  blob_url NVARCHAR(MAX),
  file_size_bytes BIGINT,
  verification_status NVARCHAR(50), -- VALID, INVALID, PENDING
  upload_timestamp DATETIME2 DEFAULT GETUTCDATE(),
  FOREIGN KEY (claim_id) REFERENCES Claims(claim_id),
  INDEX IDX_claim_document ON document_id
);

-- Read Replica optimized indexes
CREATE NONCLUSTERED INDEX IDX_status_date 
  ON Claims(status, created_at) 
  INCLUDE (total_amount, user_id);

CREATE NONCLUSTERED INDEX IDX_user_claims 
  ON Claims(user_id) 
  INCLUDE (status, total_amount);
```

**Connection String**:
```
Server=tcp:claims-db-prod.database.windows.net,1433;
Initial Catalog=ClaimsDB;
Persist Security Info=False;
User ID=sqladmin;
Password=<your-secure-password>;
MultipleActiveResultSets=False;
Encrypt=True;
TrustServerCertificate=False;
Connection Timeout=30;
```

## 11 MCP Servers Integration

| # | MCP Server | Phase | Purpose | Integration Point |
|---|-----------|-------|---------|------------------|
| 1 | **GitHub MCP** | Planning | CI/CD, version control | Deploy to AKS via GitHub Actions |
| 2 | **Filesystem MCP** | Requirements | BRD, documentation | Maintain specs in Git |
| 3 | **Mermaid MCP** | Design | Architecture diagrams | Create flow diagrams |
| 4 | **DrawIO MCP** | Design | Visual diagrams | Professional diagram export |
| 5 | **Codebase MCP** | Development | Code analysis | Analyze microservices code |
| 6 | **Fetch MCP** | API | Integration testing | Test APIM endpoints |
| 7 | **Puppeteer MCP** | Testing | E2E testing | Browser automation tests |
| 8 | **Web Scraper MCP** | Performance | Metrics collection | Monitor API performance |
| 9 | **Terraform MCP** | Infrastructure | IaC provisioning | Deploy AKS, APIM, SQL |
| 10 | **Security MCP** | Compliance | Code scanning | SAST/DAST on AKS |
| 11 | **PostgreSQL MCP** | Monitoring | Analytics queries | Query analytics database |

## Deployment Architecture

### Resource Groups
```
Resource Group: Insurance-Claims-Prod-RG (East US)
├── API Management
│   ├── apim-claims-prod
│   └── Developer Portal
├── Kubernetes
│   ├── aks-claims-prod
│   ├── aks-nodepool-system (3 nodes)
│   ├── aks-nodepool-processing (5-20 nodes auto-scale)
│   └── Container Registry: claimsacr
├── Databases
│   ├── sqlserver-claims-prod
│   ├── claims-db (Primary)
│   ├── claims-db-replica (Read Replica)
│   ├── cosmosdb-claims
│   └── postgresql-claims-analytics
├── Storage
│   ├── blobstorage-claims
│   ├── fileshare-claims
│   └── queuestorage-claims
├── Networking
│   ├── vnet-claims-prod
│   ├── subnet-apim
│   ├── subnet-aks
│   ├── subnet-database
│   └── Network Security Groups
├── Security
│   ├── keyvault-claims-prod
│   ├── Application Gateway (WAF)
│   └── Firewall rules
└── Monitoring
    ├── Application Insights
    ├── Log Analytics Workspace
    ├── Azure Monitor
    └── Action Groups
```

### CICD Pipeline with GitHub Actions

```yaml
name: Deploy to AKS

on:
  push:
    branches: [ main ]
    paths:
      - 'src/**'
      - 'k8s/**'

jobs:
  build-and-deploy:
    runs-on: ubuntu-latest
    
    steps:
      - uses: actions/checkout@v2
      
      - name: Build Docker Images
        run: |
          docker build -t claimsacr.azurecr.io/api-service:${{ github.sha }} .
          docker push claimsacr.azurecr.io/api-service:${{ github.sha }}
      
      - name: Deploy to AKS
        uses: Azure/aks-set-context@v1
        with:
          creds: ${{ secrets.AZURE_CREDENTIALS }}
          resource-group: Insurance-Claims-Prod-RG
          cluster-name: aks-claims-prod
      
      - name: Update Kubernetes manifests
        run: |
          kubectl set image deployment/api-service \
            api-service=claimsacr.azurecr.io/api-service:${{ github.sha }} \
            -n production
      
      - name: Verify Deployment
        run: |
          kubectl rollout status deployment/api-service -n production
```

## Terraform Configuration for AKS

```hcl
# main.tf
resource "azurerm_kubernetes_cluster" "claims" {
  name                = "aks-claims-prod"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  dns_prefix          = "claims-aks"
  
  default_node_pool {
    name                = "system"
    vm_size             = "Standard_DS2_v2"
    node_count          = 3
    availability_zones  = ["1", "2", "3"]
    type                = "VirtualMachineScaleSets"
  }
  
  network_profile {
    network_plugin    = "azure"
    service_cidr      = "10.0.0.0/16"
    docker_bridge_cidr = "172.17.0.1/16"
  }
  
  identity {
    type = "SystemAssigned"
  }
}

resource "azurerm_kubernetes_cluster_node_pool" "processing" {
  name                  = "processing"
  kubernetes_cluster_id = azurerm_kubernetes_cluster.claims.id
  vm_size               = "Standard_D4s_v3"
  node_count            = 5
  availability_zones    = ["1", "2", "3"]
  
  auto_scaling_enabled = true
  min_count            = 5
  max_count            = 20
}

resource "azurerm_api_management" "main" {
  name                = "apim-claims-prod"
  location            = azurerm_resource_group.main.location
  resource_group_name = azurerm_resource_group.main.name
  publisher_name      = "Claims API"
  publisher_email     = "api@claims.health"
  sku_name            = "Standard_2"
}

resource "azurerm_mssql_server" "main" {
  name                         = "sqlserver-claims-prod"
  resource_group_name          = azurerm_resource_group.main.name
  location                     = azurerm_resource_group.main.location
  version                      = "12.0"
  administrator_login          = "sqladmin"
  administrator_login_password = random_password.db_password.result
}

resource "azurerm_mssql_database" "claims" {
  name           = "ClaimsDB"
  server_id      = azurerm_mssql_server.main.id
  collation      = "SQL_Latin1_General_CP1_CI_AS"
  sku_name       = "BC_Gen5_8"  # Business Critical
  zone_redundant = true
  
  geo_backup_enabled = true
  backup_retention_days = 35
}
```

## Security Architecture

### Network Security
- **NSGs**: Segment traffic by tier
- **Private Endpoints**: Database access only through private IP
- **Azure Firewall**: Centralized threat protection
- **Azure WAF**: Protect APIM and application endpoints

### Data Security
- **TDE**: SQL database encryption at rest
- **Connection Encryption**: TLS 1.2+ for all communication
- **Key Vault**: Centralized secret management
- **Managed Identities**: Pod-to-Azure resource authentication

### API Security
- **API Management Policies**: Enforce authentication/authorization
- **OAuth 2.0**: Secure API access
- **Rate Limiting**: Prevent abuse
- **IP Filtering**: Whitelist trusted clients

## High Availability & Disaster Recovery

| Component | HA Strategy | RTO | RPO |
|-----------|------------|-----|-----|
| AKS | Multi-zone deployment | <5 min | <1 min |
| APIM | Standard tier HA | <5 min | Near-zero |
| Azure SQL | Zone-redundant, auto-failover | <5 min | <1 sec |
| CosmosDB | Multi-region replication | <15 min | <5 sec |
| Storage | GRS (geo-redundant) | <30 min | <5 min |

