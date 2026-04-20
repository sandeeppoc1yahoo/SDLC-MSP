# MCP Server Setup Reference Guide

## 1. Story Creation MCP - GitHub Integration

### Installation
```bash
npm install -g @modelcontextprotocol/server-github
```

### Configuration
```json
{
  "story-creation": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-github"],
    "env": {
      "GITHUB_PERSONAL_ACCESS_TOKEN": ""
    }
  }
}
```

### Usage Commands
- Create user story: `Create a GitHub issue for user story: "User login with MFA"`
- List sprint items: `List all GitHub issues in sprint backlog`
- Estimate story points: `Estimate story points for issue #123`
- Link issues: `Link issue #123 to epic #456`

---

## 2. BRD Documentation MCP - Filesystem

### Installation
```bash
npm install -g @modelcontextprotocol/server-filesystem
```

### Configuration
```json
{
  "brd-requirements": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-filesystem", "."]
  }
}
```

### Directory Structure
```
/brd-documents/
├── /templates/
│   ├── brd-template.md
│   ├── requirements-template.md
│   └── stakeholder-analysis-template.md
├── /active/
│   ├── project-brd.md
│   ├── functional-requirements.md
│   └── non-functional-requirements.md
└── /archived/
    └── previous-versions/
```

### Usage Commands
- Create BRD: `Generate a Business Requirements Document`
- Add requirements: `Add functional requirements for payment module`
- Trace requirements: `Show traceability matrix for requirements`
- Export documentation: `Export BRD as PDF/Word`

---

## 3. Architecture Diagram MCP - Mermaid

### Installation
```bash
npm install -g @modelcontextprotocol/server-mermaid
```

### Configuration
```json
{
  "architecture-diagram": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-mermaid"]
  }
}
```

### Supported Diagram Types
- Flowcharts
- Sequence diagrams
- Class diagrams
- State diagrams
- ER diagrams
- Gantt charts
- Git graphs
- User journey diagrams
- C4 diagrams

### Usage Commands
- System architecture: `Create C4 architecture diagram for ecommerce platform`
- Data flow: `Generate data flow diagram for payment processing`
- Sequence: `Create sequence diagram for user registration flow`
- Deployment: `Draw deployment architecture with Kubernetes`

---

## 4. Coding MCP - Codebase Context

### Installation
```bash
npm install -g @modelcontextprotocol/server-codebase-context
```

### Configuration
```json
{
  "coding": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-codebase-context"]
  }
}
```

### Supported Languages
- Python, JavaScript/TypeScript
- Java, C#, C++
- Go, Rust, Ruby
- PHP, Swift, Kotlin

### Usage Commands
- Analyze code: `Analyze code quality of the authentication module`
- Refactor: `Suggest refactoring for this function`
- Dependencies: `Map all dependencies in the project`
- Code review: `Review code for best practices and performance`
- Bug detection: `Find potential bugs in this code section`

---

## 5. API Design MCP - Fetch/HTTP

### Installation
```bash
npm install -g @modelcontextprotocol/server-fetch
```

### Configuration
```json
{
  "api-design": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-fetch"]
  }
}
```

### Supported Formats
- REST API
- GraphQL
- OpenAPI/Swagger
- AsyncAPI
- Protocol Buffers

### Usage Commands
- Design API: `Create OpenAPI spec for User Management API`
- Test endpoint: `Test POST /api/users with sample payload`
- Validate response: `Validate response against schema`
- Generate docs: `Generate API documentation from OpenAPI spec`
- Mock API: `Create mock API server`

---

## 6. Functional Testing MCP - Puppeteer

### Installation
```bash
npm install -g @modelcontextprotocol/server-puppeteer
```

### Configuration
```json
{
  "functional-testing": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-puppeteer"]
  }
}
```

### Capabilities
- Headless browser automation
- Screenshots & video recording
- DOM inspection
- Form filling & submission
- Click tracking
- Performance metrics

### Usage Commands
- Create test: `Write Puppeteer test for login flow`
- Record interaction: `Record browser interaction for checkout`
- Screenshot: `Take screenshot of page after login`
- Performance: `Measure page load performance`
- Cross-browser: `Test login flow on Chrome, Firefox, Safari`

---

## 7. Performance Testing MCP

### Installation
```bash
npm install -g @modelcontextprotocol/server-web-scraping
```

### Configuration
```json
{
  "performance-testing": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-web-scraping"]
  }
}
```

### Metrics Tracked
- Response time
- Throughput
- Error rate
- Resource utilization
- Latency percentiles

### Usage Commands
- Load test: `Run load test with 1000 concurrent users`
- Stress test: `Gradually increase load to find breaking point`
- Spike test: `Test with sudden traffic spike`
- Soak test: `Run 24-hour endurance test`
- Report: `Generate performance test report`

---

## 8. IaC/Terraform MCP

### Installation
```bash
# Install Terraform first
# Windows (Chocolatey)
choco install terraform

# macOS
brew install terraform

# Linux
# Download from https://www.terraform.io/downloads

# Then install MCP
npm install -g @modelcontextprotocol/server-terraform
```

### Configuration
```json
{
  "iac-terraform": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-terraform"],
    "env": {
      "AWS_ACCESS_KEY_ID": "",
      "AWS_SECRET_ACCESS_KEY": "",
      "AWS_REGION": "us-east-1"
    }
  }
}
```

### Supported Providers
- AWS
- Azure
- Google Cloud
- Kubernetes
- Docker
- GitHub
- Datadog

### Usage Commands
- Generate infrastructure: `Create Terraform for AWS VPC, RDS, and EC2`
- Plan deployment: `Show terraform plan for staging environment`
- Deploy: `Apply terraform configuration to production`
- Destroy: `Generate destroy plan for cleanup`
- Estimate cost: `Estimate AWS costs for this infrastructure`

---

## 9. Security MCP

### Installation
```bash
npm install -g @modelcontextprotocol/server-security
```

### Configuration
```json
{
  "security": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-security"]
  }
}
```

### Security Checks Included
- Dependency vulnerability scanning (OWASP, CVE)
- SAST (Static Application Security Testing)
- Secrets detection
- OWASP Top 10 validation
- Security best practices
- Compliance checking (SOC 2, PCI-DSS, HIPAA)

### Usage Commands
- Scan vulnerabilities: `Scan project for security vulnerabilities`
- Check secrets: `Detect exposed secrets in code`
- OWASP audit: `Check compliance with OWASP Top 10`
- Dependency audit: `Audit all dependencies for known vulnerabilities`
- Security report: `Generate security audit report`

---

## 10. Observability & Monitoring MCP - PostgreSQL

### Installation
```bash
# Install PostgreSQL
# Windows: https://www.postgresql.org/download/windows/
# macOS: brew install postgresql
# Linux: sudo apt install postgresql

# Start PostgreSQL service
# Windows: pg_ctl start
# macOS: brew services start postgresql
# Linux: sudo systemctl start postgresql

# Install MCP
npm install -g @modelcontextprotocol/server-postgres
```

### Configuration
```json
{
  "observability-monitoring": {
    "command": "npx",
    "args": ["-y", "@modelcontextprotocol/server-postgres"],
    "env": {
      "PGHOST": "localhost",
      "PGPORT": "5432",
      "PGDATABASE": "monitoring",
      "PGUSER": "postgres",
      "PGPASSWORD": "password"
    }
  }
}
```

### Database Schema
```sql
-- Metrics table
CREATE TABLE metrics (
  id SERIAL PRIMARY KEY,
  timestamp TIMESTAMP,
  service_name VARCHAR(100),
  metric_name VARCHAR(100),
  value FLOAT,
  tags JSONB
);

-- Logs table
CREATE TABLE logs (
  id SERIAL PRIMARY KEY,
  timestamp TIMESTAMP,
  service_name VARCHAR(100),
  level VARCHAR(20),
  message TEXT,
  context JSONB
);

-- Alerts table
CREATE TABLE alerts (
  id SERIAL PRIMARY KEY,
  name VARCHAR(100),
  condition TEXT,
  threshold FLOAT,
  status VARCHAR(20)
);
```

### Usage Commands
- Store metrics: `Store API response time metrics`
- Query logs: `Query logs for errors in authentication service`
- Create dashboard: `Create monitoring dashboard for API services`
- Set alerts: `Alert when response time exceeds 1000ms`
- SLA tracking: `Track SLA compliance for services`

---

## Quick Configuration Template

Copy this template to get started:

```json
{
  "mcpServers": {
    "story-creation": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "disabled": false
    },
    "brd-requirements": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem", "."],
      "disabled": false
    },
    "architecture-diagram": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-mermaid"],
      "disabled": false
    },
    "coding": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-codebase-context"],
      "disabled": false
    },
    "api-design": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-fetch"],
      "disabled": false
    },
    "functional-testing": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-puppeteer"],
      "disabled": false
    },
    "performance-testing": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-web-scraping"],
      "disabled": false
    },
    "iac-terraform": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-terraform"],
      "disabled": false
    },
    "security": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-security"],
      "disabled": false
    },
    "observability-monitoring": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-postgres"],
      "disabled": false
    }
  }
}
```

---

**All servers are open-source and require NO API keys** ✓
