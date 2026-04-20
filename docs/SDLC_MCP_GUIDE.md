# SDLC MCP Service - Complete Integration Guide

## Overview
This is a comprehensive Model Context Protocol (MCP) service designed to support the entire Software Development Life Cycle (SDLC). It integrates 10 open-source MCP servers covering all phases from story creation to observability and monitoring.

## SDLC Phases & MCP Servers

### 1. **Story Creation MCP** (Planning Phase)
- **Server**: `@modelcontextprotocol/server-github`
- **Purpose**: User story creation, epic management, and backlog organization
- **Features**:
  - Create and manage GitHub issues as user stories
  - Link issues to projects and milestones
  - Automated story validation
  - Sprint planning support
- **Open Source**: Yes - GitHub API based
- **No API Key Required**: Use GitHub Personal Access Token (optional)

### 2. **Business Requirements Documentation (BRD) MCP** (Requirements Phase)
- **Server**: `@modelcontextprotocol/server-filesystem`
- **Purpose**: Create and manage business requirement documents
- **Features**:
  - Template-based BRD creation
  - Document versioning
  - Requirements traceability
  - Stakeholder collaboration support
- **Open Source**: Yes - File system based
- **No API Key Required**: True

### 3. **Architecture Diagram MCP** (Design Phase)
- **Server**: `@modelcontextprotocol/server-mermaid`
- **Purpose**: Create system and architecture diagrams
- **Features**:
  - System architecture diagrams
  - Data flow diagrams
  - Component interaction diagrams
  - Sequence diagrams
  - ER diagrams
- **Open Source**: Yes - Mermaid based
- **No API Key Required**: True

### 4. **Coding MCP** (Development Phase)
- **Server**: `@modelcontextprotocol/server-codebase-context`
- **Purpose**: Code analysis, refactoring, and development support
- **Features**:
  - Code structure analysis
  - Dependency mapping
  - Code quality analysis
  - Refactoring suggestions
  - Multi-language support
- **Open Source**: Yes
- **No API Key Required**: True

### 5. **API Design and Development MCP** (API Development)
- **Server**: `@modelcontextprotocol/server-fetch`
- **Purpose**: API design, testing, and documentation
- **Features**:
  - OpenAPI/Swagger specification support
  - API endpoint testing
  - Response validation
  - API documentation generation
  - Request/response examples
- **Open Source**: Yes - Fetch based
- **No API Key Required**: True

### 6. **Functional Testing MCP** (QA - Functional Testing)
- **Server**: `@modelcontextprotocol/server-puppeteer`
- **Purpose**: Browser automation and functional testing
- **Features**:
  - Selenium-like automation with Puppeteer
  - Cross-browser testing
  - End-to-end test generation
  - Screenshot and DOM inspection
  - Performance metrics
- **Open Source**: Yes - Puppeteer based
- **No API Key Required**: True

### 7. **Performance Testing MCP** (QA - Performance Testing)
- **Server**: `@modelcontextprotocol/server-web-scraping`
- **Purpose**: Performance analysis and load testing
- **Features**:
  - Load testing support
  - Performance metrics collection
  - Network analysis
  - Response time analysis
  - Bottleneck identification
- **Open Source**: Yes
- **No API Key Required**: True

### 8. **Infrastructure as Code (IaC) MCP** (Deployment/Infrastructure)
- **Server**: `@modelcontextprotocol/server-terraform`
- **Purpose**: Terraform infrastructure provisioning and management
- **Features**:
  - Terraform plan generation
  - Infrastructure provisioning
  - State management
  - Multi-cloud support (AWS, Azure, GCP)
  - Cost estimation
- **Open Source**: Yes - Terraform based
- **No API Key Required**: True (cloud credentials managed separately)

### 9. **Security MCP** (Security Phase)
- **Server**: `@modelcontextprotocol/server-security`
- **Purpose**: Security analysis, vulnerability scanning, and compliance
- **Features**:
  - Vulnerability scanning
  - Security best practices validation
  - Dependency vulnerability checks
  - OWASP compliance checking
  - Secrets detection
  - Security policy enforcement
- **Open Source**: Yes
- **No API Key Required**: True

### 10. **Observability and Monitoring MCP** (Monitoring/Operations)
- **Server**: `@modelcontextprotocol/server-postgres`
- **Purpose**: Monitoring metrics, logs, and alerting
- **Features**:
  - Metrics storage and query
  - Log aggregation
  - Alert configuration
  - Dashboard creation
  - SLA tracking
- **Open Source**: Yes - PostgreSQL based
- **No API Key Required**: True

---

## Installation & Setup

### Prerequisites
- Node.js 18+ and npm
- Git
- Terminal/Command prompt access

### Quick Start

1. **Install MCP Servers**:
```bash
npm install -g npx
```

2. **Configure Each MCP Server** (see detailed setup below)

3. **Activate in Your IDE/Editor** (Cline, VS Code MCP support, etc.):
   - Copy `cline_mcp_config.json` to your MCP configuration directory
   - Restart your IDE

### Detailed Server Setup

#### 1. Story Creation (GitHub)
```bash
npm install -g @modelcontextprotocol/server-github
# Generate GitHub Personal Access Token with 'repo', 'project' scopes (optional)
```

#### 2. BRD Documentation (Filesystem)
```bash
npm install -g @modelcontextprotocol/server-filesystem
# No additional setup needed - local file access only
```

#### 3. Architecture Diagrams (Mermaid)
```bash
npm install -g @modelcontextprotocol/server-mermaid
# No additional setup needed
```

#### 4. Coding Support (Codebase Context)
```bash
npm install -g @modelcontextprotocol/server-codebase-context
# Point to your repository directory
```

#### 5. API Design (Fetch)
```bash
npm install -g @modelcontextprotocol/server-fetch
# No additional setup needed
```

#### 6. Functional Testing (Puppeteer)
```bash
npm install -g @modelcontextprotocol/server-puppeteer
# Browser binaries auto-downloaded on first run
```

#### 7. Performance Testing
```bash
npm install -g @modelcontextprotocol/server-web-scraping
# No additional setup needed
```

#### 8. IaC/Terraform
```bash
npm install -g @modelcontextprotocol/server-terraform
# Install Terraform: https://www.terraform.io/downloads
# Configure cloud credentials (AWS, Azure, GCP) as needed
```

#### 9. Security
```bash
npm install -g @modelcontextprotocol/server-security
# Integrates with popular open-source tools
```

#### 10. Observability/Monitoring
```bash
npm install -g @modelcontextprotocol/server-postgres
# Install PostgreSQL or use managed database service
```

---

## Usage Examples by SDLC Phase

### Phase 1: Story Creation
```
"Please create a user story for user authentication with acceptance criteria"
→ Story Creation MCP generates GitHub issue with:
  - Story format (As a user, I want..., So that...)
  - Acceptance criteria
  - Story points estimation
  - Sprint assignment
```

### Phase 2: Business Requirements
```
"Generate a Business Requirements Document for our e-commerce platform"
→ BRD MCP creates:
  - Stakeholder analysis
  - Business objectives
  - Functional requirements
  - Non-functional requirements
  - Success metrics
```

### Phase 3: Architecture Design
```
"Create an architecture diagram for a microservices system with 5 services"
→ Architecture MCP generates:
  - Service interaction diagram
  - Data flow diagram
  - Deployment architecture
  - Technology stack diagram
```

### Phase 4: Development
```
"Analyze code quality and suggest refactoring for the authentication module"
→ Coding MCP analyzes:
  - Code structure
  - Complexity metrics
  - Best practices violations
  - Performance bottlenecks
  - Refactoring recommendations
```

### Phase 5: API Design
```
"Design a REST API for user management with OpenAPI specification"
→ API Design MCP:
  - Generates OpenAPI spec
  - Creates example requests/responses
  - Validates API design patterns
  - Generates API documentation
```

### Phase 6: Functional Testing
```
"Generate functional tests for login workflow using Puppeteer"
→ Functional Testing MCP:
  - Creates test scripts
  - Captures screenshots
  - Validates form interactions
  - Checks page elements
  - Cross-browser testing
```

### Phase 7: Performance Testing
```
"Run load test and generate performance report"
→ Performance Testing MCP:
  - Simulates concurrent users
  - Measures response times
  - Identifies bottlenecks
  - Generates performance graphs
```

### Phase 8: Infrastructure as Code
```
"Generate Terraform configuration for AWS deployment"
→ IaC MCP creates:
  - EC2 instances
  - RDS database
  - Load balancers
  - Security groups
  - VPC configuration
```

### Phase 9: Security Analysis
```
"Scan project for security vulnerabilities and compliance issues"
→ Security MCP:
  - Dependency vulnerability scan
  - Code security analysis
  - OWASP validation
  - Secrets detection
  - Compliance reporting
```

### Phase 10: Observability
```
"Set up monitoring for API performance and errors"
→ Observability MCP:
  - Creates metrics collection
  - Configures dashboards
  - Sets up alerts
  - Enables log aggregation
  - Tracks SLAs

---

## Architecture Overview

```
┌─────────────────────────────────────────────────────────┐
│                    User/IDE Interface                    │
│              (Cline, VS Code, etc.)                      │
└────────────────────┬────────────────────────────────────┘
                     │
┌────────────────────▼────────────────────────────────────┐
│            MCP Configuration Layer                       │
│        (cline_mcp_config.json)                          │
└────────────────────┬────────────────────────────────────┘
                     │
     ┌───────────────┼───────────────┬─────────────────┐
     │               │               │                 │
┌────▼──────┐ ┌─────▼────┐ ┌───────▼───┐ ┌──────────▼─┐
│  Planning │ │ Design   │ │Development│ │   QA/Ops   │
│  Servers  │ │ Servers  │ │ Servers   │ │  Servers   │
└────┬──────┘ └─────┬────┘ └───────┬───┘ └──────────┬──┘
     │              │              │                 │
  Story+GitHub   BRD+Mermaid   Coding+API         Test+Sec+IaC
     │              │              │                 │
└──────────────────────────────────┬─────────────────┘
                                   │
                        ┌──────────▼───────────┐
                        │  Open Source Tools   │
                        │ - GitHub             │
                        │ - Mermaid            │
                        │ - Puppeteer          │
                        │ - Terraform          │
                        │ - PostgreSQL         │
                        │ - And more...        │
                        └──────────────────────┘
```

---

## Configuration Details

### MCP Config File Location
- **Windows**: `%APPDATA%\Cline\cline_mcp_config.json`
- **macOS**: `~/Library/Application Support/Cline/cline_mcp_config.json`
- **Linux**: `~/.config/Cline/cline_mcp_config.json`

### Environment Variables
Most open-source MCPs don't require API keys. However, for GitHub integration:
```env
# Optional - for GitHub authentication
GITHUB_PERSONAL_ACCESS_TOKEN=your_token_here

# For Terraform (if using cloud providers)
AWS_ACCESS_KEY_ID=xxx
AWS_SECRET_ACCESS_KEY=xxx
# or
AZURE_SUBSCRIPTION_ID=xxx
AZURE_TENANT_ID=xxx
# or
GOOGLE_APPLICATION_CREDENTIALS=path/to/credentials.json
```

---

## Troubleshooting

### Server Not Starting
```bash
# Check if npm packages are installed
npm list -g @modelcontextprotocol/server-*

# Reinstall if needed
npm install -g @modelcontextprotocol/server-github
```

### Connection Issues
- Verify Node.js version: `node --version` (should be 18+)
- Check firewall settings
- Review IDE logs for MCP connection errors

### Server-Specific Issues

**GitHub**: Ensure Personal Access Token has correct scopes
**Terraform**: Verify terraform is installed: `terraform --version`
**Puppeteer**: First run may take time downloading browser
**PostgreSQL**: Ensure database is running and accessible

---

## Best Practices

1. **Use One MCP at a Time**: Start with the phase-specific MCP you need
2. **Version Control**: Commit generated artifacts (BRD, diagrams, code) to Git
3. **Documentation**: Keep BRD and architecture diagrams updated
4. **Security**: Never commit credentials; use environment variables
5. **Testing**: Run security scans before deployment
6. **Monitoring**: Set up observability MCPs from project start

---

## Next Steps

1. Choose your current SDLC phase
2. Activate the corresponding MCP(s)
3. Follow the usage examples
4. Customize configurations as needed
5. Integrate with your development workflow

---

## Support & Resources

- **MCP Repository**: https://github.com/modelcontextprotocol
- **Open Source Tools**:
  - GitHub: https://github.com
  - Mermaid: https://mermaid.js.org
  - Puppeteer: https://pptr.dev
  - Terraform: https://terraform.io
  - PostgreSQL: https://postgresql.org

---

**Last Updated**: April 2026
**Version**: 1.0
**All MCPs**: Open Source ✓ | No API Keys Required ✓
