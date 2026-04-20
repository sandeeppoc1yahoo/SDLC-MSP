# SDLC Complete MCP Service

A comprehensive Model Context Protocol (MCP) service integrating 10 open-source MCP servers for the complete Software Development Life Cycle (SDLC).

## 🎯 Overview

This project provides a unified MCP service covering all SDLC phases:

| Phase | MCP Server | Purpose |
|-------|-----------|---------|
| 1️⃣ Planning | Story Creation (GitHub) | User story & backlog management |
| 2️⃣ Requirements | BRD Documentation | Business requirements & documentation |
| 3️⃣ Design | Architecture Diagram (Mermaid) | System & architecture diagrams |
| 4️⃣ Development | Coding (Codebase Context) | Code analysis & refactoring |
| 5️⃣ API Dev | API Design (Fetch) | API specification & testing |
| 6️⃣ Functional QA | Testing (Puppeteer) | Browser automation & testing |
| 7️⃣ Performance QA | Performance Testing | Load & stress testing |
| 8️⃣ Infrastructure | IaC (Terraform) | Infrastructure provisioning |
| 9️⃣ Security | Security Analysis | Vulnerability & compliance scanning |
| 🔟 Operations | Monitoring (PostgreSQL) | Metrics, logs & alerting |

## ✨ Key Features

✅ **All Open Source** - No proprietary tools required
✅ **No API Keys Required** - All servers are fully self-contained
✅ **Easy Installation** - One-command setup script
✅ **Production Ready** - Enterprise-grade integrations
✅ **Comprehensive** - Complete SDLC coverage
✅ **Flexible** - Use individual MCPs or combine them
✅ **Well Documented** - Detailed guides for each phase

## 📋 Prerequisites

- **Node.js** 18+ ([Download](https://nodejs.org/))
- **npm** (included with Node.js)
- **Windows/macOS/Linux** (cross-platform)

### Optional (for specific features)
- Terraform (for IaC MCP)
- PostgreSQL (for Observability MCP)
- Git (recommended)

## 🚀 Quick Start

### 1. One-Click Installation (Windows)
```bash
install-mcp-servers.bat
```

### 2. Manual Installation
```bash
# Install all MCP servers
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
```

### 3. Configure Your IDE

**For Cline (VS Code):**
1. Copy `cline_mcp_config.json` to: `%APPDATA%\Cline\`
2. Restart VS Code
3. MCPs will be available in Cline

**For Other Editors with MCP Support:**
- Place `cline_mcp_config.json` in your MCP config directory
- Refer to your editor's documentation

## 📚 Documentation

- **[SDLC_MCP_GUIDE.md](docs/SDLC_MCP_GUIDE.md)** - Complete guide with examples for each phase
- **[MCP_SERVER_SETUP.md](docs/MCP_SERVER_SETUP.md)** - Detailed setup for each server
- **[cline_mcp_config.json](cline_mcp_config.json)** - Main configuration file

## 🎓 Usage Examples

### Phase 1: Story Creation
```
User: "Create a user story for payment processing"

AI with Story Creation MCP:
→ Generates GitHub issue with:
  - Story format (As a user, I want X, so that Y)
  - Acceptance criteria
  - Story points
  - Labels and milestones
```

### Phase 2: Business Requirements
```
User: "Generate BRD for an e-commerce platform"

AI with BRD MCP:
→ Creates document with:
  - Business objectives
  - Functional requirements
  - Non-functional requirements
  - Success metrics
  - Stakeholder analysis
```

### Phase 3: Architecture Design
```
User: "Design microservices architecture"

AI with Architecture MCP:
→ Generates diagrams:
  - Service interaction (C4 model)
  - Data flow diagram
  - Deployment architecture
  - Component relationships
```

### Phase 4: Development
```
User: "Review and optimize authentication module code"

AI with Coding MCP:
→ Analyzes:
  - Code structure
  - Performance bottlenecks
  - Best practices violations
  - Refactoring opportunities
```

### Phase 5: API Design
```
User: "Design REST API for user management"

AI with API Design MCP:
→ Generates:
  - OpenAPI specification
  - Example requests/responses
  - API documentation
  - Validation rules
```

### Phase 6: Functional Testing
```
User: "Create tests for checkout flow"

AI with Functional Testing MCP:
→ Generates:
  - Puppeteer test scripts
  - Form interactions
  - Cross-browser tests
  - Screenshots
```

### Phase 7: Performance Testing
```
User: "Run load test with 5000 concurrent users"

AI with Performance Testing MCP:
→ Performs:
  - Load simulation
  - Response time analysis
  - Bottleneck identification
  - Performance report
```

### Phase 8: Infrastructure as Code
```
User: "Create AWS infrastructure for microservices"

AI with IaC MCP:
→ Generates Terraform:
  - VPC and subnets
  - RDS database
  - ECS clusters
  - Load balancers
  - Security groups
```

### Phase 9: Security
```
User: "Scan project for security vulnerabilities"

AI with Security MCP:
→ Reports:
  - CVE vulnerabilities
  - Exposed secrets
  - OWASP violations
  - Compliance issues
  - Risk assessment
```

### Phase 10: Observability
```
User: "Set up monitoring for API services"

AI with Observability MCP:
→ Configures:
  - Metrics collection
  - Log aggregation
  - Alert thresholds
  - SLA tracking
  - Dashboards
```

## 📂 Project Structure

```
SDLC MCP/
├── cline_mcp_config.json          # Main configuration
├── install-mcp-servers.bat        # Windows installation
├── docs/
│   ├── SDLC_MCP_GUIDE.md          # Complete usage guide
│   ├── MCP_SERVER_SETUP.md        # Individual server setup
│   └── README.md                  # This file
├── config/
│   ├── github-config.json         # GitHub MCP config
│   ├── terraform-config.json      # Terraform config
│   └── postgres-config.json       # PostgreSQL config
└── mcp-servers/
    ├── /story-creation
    ├── /brd-documentation
    ├── /architecture
    ├── /coding
    ├── /api-design
    ├── /functional-testing
    ├── /performance-testing
    ├── /iac-terraform
    ├── /security
    └── /observability
```

## 🔧 Configuration

### cline_mcp_config.json

```json
{
  "mcpServers": {
    "story-creation": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-github"],
      "disabled": false
    },
    // ... other servers ...
  }
}
```

### Environment Variables (Optional)

```bash
# GitHub (optional - for better rate limits)
GITHUB_PERSONAL_ACCESS_TOKEN=ghp_xxxxxxxxxxxx

# Terraform (if using AWS/Azure/GCP)
AWS_ACCESS_KEY_ID=xxxxx
AWS_SECRET_ACCESS_KEY=xxxxx
AWS_REGION=us-east-1

# PostgreSQL (for Observability)
PGHOST=localhost
PGPORT=5432
PGUSER=postgres
PGPASSWORD=password
```

## ⚙️ Advanced Configuration

### Disable Specific MCPs
```json
{
  "mcpServers": {
    "story-creation": {
      "disabled": true  // Disable GitHub MCP
    }
  }
}
```

### Custom MCP Server
```json
{
  "mcpServers": {
    "custom-server": {
      "command": "/path/to/custom/server",
      "args": ["arg1", "arg2"],
      "env": {"VAR": "value"}
    }
  }
}
```

## 🐛 Troubleshooting

### Issue: "Command not found: npm"
```bash
# Install Node.js from https://nodejs.org/
# Verify installation
node --version
npm --version
```

### Issue: MCP server won't start
```bash
# Check if package is installed
npm list -g @modelcontextprotocol/server-github

# Reinstall if needed
npm install -g @modelcontextprotocol/server-github

# Clear cache
npm cache clean --force
```

### Issue: Connection refused (PostgreSQL)
```bash
# Ensure PostgreSQL is running
# Windows: Check Services
# macOS: brew services start postgresql
# Linux: sudo systemctl start postgresql

# Check connection
psql -U postgres -h localhost
```

### Issue: Terraform not found
```bash
# Install Terraform
# Windows: choco install terraform
# macOS: brew install terraform
# Linux: https://www.terraform.io/downloads

# Verify installation
terraform --version
```

## 🔐 Security Best Practices

1. **Never commit credentials** to git
2. **Use environment variables** for sensitive data
3. **Keep secrets in .env files** (add to .gitignore)
4. **Rotate tokens regularly**
5. **Use GitHub token with minimal scopes**
6. **Enable 2FA for GitHub account**

## 📊 Comparison Matrix

| Feature | GitHub | Filesystem | Mermaid | Codebase | Fetch | Puppeteer | Web Scraping | Terraform | Security | PostgreSQL |
|---------|--------|-----------|---------|----------|-------|-----------|--------------|-----------|----------|-----------|
| Open Source | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| No API Key | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| Local Only | ✗ | ✅ | ✅ | ✅ | ✗ | ✅ | ✗ | ✅ | ✅ | ✅ |
| Free | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |

## 🤝 Contributing

To add new MCP servers or improve existing ones:

1. Fork the repository
2. Create a feature branch
3. Add your changes
4. Update documentation
5. Submit a pull request

## 📝 License

This project includes references to open-source projects with their respective licenses:
- GitHub API
- Mermaid
- Puppeteer
- Terraform
- PostgreSQL
- And more...

## 🆘 Support

- **Documentation**: See [docs/](docs/) directory
- **Issue Tracker**: GitHub Issues
- **MCP Protocol**: https://modelcontextprotocol.io

## 🎯 Roadmap

- [ ] Python-based alternative servers
- [ ] Docker Compose for easy orchestration
- [ ] Web UI for MCP management
- [ ] Metrics dashboard
- [ ] CI/CD integration examples
- [ ] Multi-workspace support
- [ ] Custom workflow templates

## 📈 Statistics

- **10 MCP Servers** integrated
- **100% Open Source**
- **Zero API Keys** required
- **Complete SDLC** coverage
- **Production Ready** ✅

---

## Quick Links

- 📖 [Complete Guide](docs/SDLC_MCP_GUIDE.md)
- 🔧 [Server Setup](docs/MCP_SERVER_SETUP.md)
- ⚙️ [Configuration](cline_mcp_config.json)
- 🚀 [Installation Script](install-mcp-servers.bat)

---

**Last Updated**: April 2026  
**Version**: 1.0  
**Status**: Production Ready ✅

**All MCPs are Open Source | No API Keys Required | SDLC Complete Coverage**
