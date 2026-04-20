# SDLC MCP Quick Reference Guide

## 📋 MCP Servers Checklist

### Installation Status
- [ ] Node.js 18+ installed (`node --version`)
- [ ] npm installed (`npm --version`)

### MCP Servers Installation
- [ ] Story Creation (GitHub) - `npm install -g @modelcontextprotocol/server-github`
- [ ] BRD Documentation (Filesystem) - `npm install -g @modelcontextprotocol/server-filesystem`
- [ ] Architecture (Mermaid) - `npm install -g @modelcontextprotocol/server-mermaid`
- [ ] Coding (Codebase) - `npm install -g @modelcontextprotocol/server-codebase-context`
- [ ] API Design (Fetch) - `npm install -g @modelcontextprotocol/server-fetch`
- [ ] Testing (Puppeteer) - `npm install -g @modelcontextprotocol/server-puppeteer`
- [ ] Performance - `npm install -g @modelcontextprotocol/server-web-scraping`
- [ ] IaC (Terraform) - `npm install -g @modelcontextprotocol/server-terraform`
- [ ] Security - `npm install -g @modelcontextprotocol/server-security`
- [ ] Monitoring (PostgreSQL) - `npm install -g @modelcontextprotocol/server-postgres`

### Configuration
- [ ] Copy `cline_mcp_config.json` to MCP config directory
- [ ] (Optional) Create GitHub Personal Access Token
- [ ] (Optional) Install Terraform
- [ ] (Optional) Install PostgreSQL
- [ ] Restart IDE/Editor

### Verification
- [ ] All MCP servers appear in IDE
- [ ] Can use each MCP in prompts
- [ ] No connection errors in logs

---

## 🎯 Usage by SDLC Phase

### Phase 1: Story Creation
```
Command: "Create a user story for payment processing with acceptance criteria"
Expected: GitHub issue with story format, acceptance criteria, story points
MCP Used: Story Creation (GitHub)
```

### Phase 2: Business Requirements
```
Command: "Generate BRD for e-commerce platform"
Expected: Complete BRD document with all sections
MCP Used: BRD Documentation (Filesystem)
```

### Phase 3: Architecture Design
```
Command: "Create system architecture diagram for microservices"
Expected: C4 diagrams showing component relationships
MCP Used: Architecture Diagram (Mermaid)
```

### Phase 4: Development
```
Command: "Analyze code quality and suggest improvements"
Expected: Code analysis with refactoring recommendations
MCP Used: Coding (Codebase Context)
```

### Phase 5: API Design
```
Command: "Design REST API for user management"
Expected: OpenAPI specification with examples
MCP Used: API Design (Fetch)
```

### Phase 6: Functional Testing
```
Command: "Create tests for login flow"
Expected: Puppeteer test script with all steps
MCP Used: Functional Testing (Puppeteer)
```

### Phase 7: Performance Testing
```
Command: "Run load test with 5000 concurrent users"
Expected: Performance report with metrics
MCP Used: Performance Testing
```

### Phase 8: Infrastructure
```
Command: "Generate Terraform for AWS deployment"
Expected: Terraform files ready to deploy
MCP Used: IaC (Terraform)
```

### Phase 9: Security
```
Command: "Scan for security vulnerabilities"
Expected: Vulnerability report with severity levels
MCP Used: Security
```

### Phase 10: Monitoring
```
Command: "Set up monitoring for API responses"
Expected: Metrics collection and alert rules configured
MCP Used: Observability (PostgreSQL)
```

---

## 🔧 Common Commands by MCP

### Story Creation (GitHub)
```
- "Create user story: As a customer, I want to..."
- "Estimate story points for issue #123"
- "List stories for sprint 25"
- "Link issue #123 to epic #456"
- "Generate acceptance criteria"
```

### BRD Documentation
```
- "Generate Business Requirements Document"
- "Add functional requirements for module X"
- "Create stakeholder analysis"
- "Generate requirements traceability matrix"
- "Export BRD as PDF"
```

### Architecture (Mermaid)
```
- "Create C4 architecture diagram"
- "Generate data flow diagram for payment"
- "Create sequence diagram for login"
- "Draw deployment architecture"
- "Create ER diagram for database"
```

### Coding (Codebase)
```
- "Analyze code quality of authentication module"
- "Find performance bottlenecks in this function"
- "Suggest refactoring for this code"
- "Map all dependencies"
- "Find potential bugs"
```

### API Design (Fetch)
```
- "Design REST API for user management"
- "Generate OpenAPI specification"
- "Test endpoint POST /api/users"
- "Create mock API server"
- "Generate API documentation"
```

### Functional Testing (Puppeteer)
```
- "Write test for login form"
- "Record checkout flow"
- "Take screenshot after login"
- "Test form validation"
- "Cross-browser test this page"
```

### Performance Testing
```
- "Run load test with 1000 users"
- "Stress test to breaking point"
- "Generate performance report"
- "Measure API latency"
- "Analyze response times"
```

### IaC (Terraform)
```
- "Generate AWS VPC and RDS configuration"
- "Create Kubernetes deployment"
- "Generate network security groups"
- "Show terraform plan"
- "Estimate AWS costs"
```

### Security
```
- "Scan for vulnerabilities"
- "Check for exposed secrets"
- "Audit OWASP Top 10 compliance"
- "Dependency vulnerability scan"
- "Generate security report"
```

### Monitoring (PostgreSQL)
```
- "Store API response metrics"
- "Query error logs from yesterday"
- "Create performance dashboard"
- "Set alert for high error rate"
- "Generate SLA report"
```

---

## 🚀 Quick Start Commands

### Windows (All-in-one)
```batch
install-mcp-servers.bat
```

### Manual (Step by Step)
```bash
# 1. Check Node.js
node --version

# 2. Install all MCPs
npm install -g @modelcontextprotocol/server-github
npm install -g @modelcontextprotocol/server-filesystem
npm install -g @modelcontextprotocol/server-mermaid
npm install -g @modelcontextprotocol/server-codebase-context
npm install -g @modelcontextprotocol/server-fetch
npm install -g @modelcontextprotocol/server-puppeteer
npm install -g @modelcontextprotocol/server-web-scraping
npm install -g @modelcontextprotocol/server-terraform
npm install -g @modelcontextprotocol/server-security
npm install -g @modelcontextprotocol/server-postgres

# 3. Verify installation
npm list -g @modelcontextprotocol

# 4. Copy config file
# Windows: %APPDATA%\Cline\cline_mcp_config.json
# macOS: ~/Library/Application\ Support/Cline/cline_mcp_config.json
# Linux: ~/.config/Cline/cline_mcp_config.json
```

---

## 📊 Feature Comparison

| Feature | GitHub | FS | Mermaid | Code | Fetch | Puppeteer | Perf | TF | Sec | Postgres |
|---------|--------|-------|---------|------|-------|-----------|------|-----|-----|----------|
| Open Source | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| No API Key | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Local Only | ❌ | ✅ | ✅ | ✅ | ❌ | ✅ | ❌ | ✅ | ✅ | ✅ |
| Free | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Setup Time | Low | Minimal | Minimal | Low | Minimal | Low | Low | Medium | Minimal | Medium |
| Performance | Fast | Fast | Fast | Medium | Medium | Medium | Medium | Medium | Fast | Medium |

---

## ⚠️ Troubleshooting Quick Fixes

### Issue: MCP not available
**Solution**: `npm install -g @modelcontextprotocol/server-NAME`

### Issue: Connection refused
**Solution**: Check if PostgreSQL running: `psql -U postgres`

### Issue: Terraform not found
**Solution**: Install Terraform from https://terraform.io/downloads

### Issue: Puppeteer slow first run
**Solution**: First run downloads browser (~500MB), wait 2-5 minutes

### Issue: GitHub token issues
**Solution**: Create new token at https://github.com/settings/tokens with repo scope

---

## 📁 File Locations

**Windows MCP Config:**
```
%APPDATA%\Cline\cline_mcp_config.json
```

**macOS MCP Config:**
```
~/Library/Application Support/Cline/cline_mcp_config.json
```

**Linux MCP Config:**
```
~/.config/Cline/cline_mcp_config.json
```

---

## 📞 Support Resources

- GitHub MCP: https://github.com/modelcontextprotocol
- MCP Protocol: https://modelcontextprotocol.io
- Mermaid Docs: https://mermaid.js.org
- Puppeteer Docs: https://pptr.dev
- Terraform Docs: https://terraform.io/docs
- PostgreSQL Docs: https://postgresql.org/docs

---

## ✅ Verification Checklist

Before using MCPs:
- [ ] All 10 MCPs installed successfully
- [ ] `cline_mcp_config.json` copied to correct location
- [ ] IDE restarted
- [ ] All MCPs visible in IDE/Cline
- [ ] Can successfully call each MCP
- [ ] No connection errors

---

**Print this guide for quick reference!**

Last Updated: April 2026 | Version 1.0 | All MCPs Ready ✅
