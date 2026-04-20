@echo off
REM SDLC MCP Setup Script for Windows
REM This script installs all required open-source MCP servers

echo.
echo ============================================
echo   SDLC MCP Service Installation
echo   Complete Setup for 10 SDLC Phases
echo ============================================
echo.

REM Check if Node.js is installed
node --version >nul 2>&1
if errorlevel 1 (
    echo ERROR: Node.js is not installed!
    echo Please install Node.js 18+ from https://nodejs.org/
    pause
    exit /b 1
)

echo [1/11] Node.js found: 
node --version
echo.

REM Install Story Creation MCP
echo [2/11] Installing Story Creation MCP (GitHub)...
call npm install -g @modelcontextprotocol/server-github
if errorlevel 1 goto error

REM Install BRD Documentation MCP
echo [3/11] Installing BRD Documentation MCP (Filesystem)...
call npm install -g @modelcontextprotocol/server-filesystem
if errorlevel 1 goto error

REM Install Architecture Diagram MCP
echo [4/11] Installing Architecture Diagram MCP (Mermaid)...
call npm install -g @modelcontextprotocol/server-mermaid
if errorlevel 1 goto error

REM Install Coding MCP
echo [5/11] Installing Coding MCP (Codebase Context)...
call npm install -g @modelcontextprotocol/server-codebase-context
if errorlevel 1 goto error

REM Install API Design MCP
echo [6/11] Installing API Design MCP (Fetch)...
call npm install -g @modelcontextprotocol/server-fetch
if errorlevel 1 goto error

REM Install Functional Testing MCP
echo [7/11] Installing Functional Testing MCP (Puppeteer)...
call npm install -g @modelcontextprotocol/server-puppeteer
if errorlevel 1 goto error

REM Install Performance Testing MCP
echo [8/11] Installing Performance Testing MCP...
call npm install -g @modelcontextprotocol/server-web-scraping
if errorlevel 1 goto error

REM Install IaC MCP
echo [9/11] Installing IaC MCP (Terraform)...
call npm install -g @modelcontextprotocol/server-terraform
if errorlevel 1 goto error

REM Install Security MCP
echo [10/11] Installing Security MCP...
call npm install -g @modelcontextprotocol/server-security
if errorlevel 1 goto error

REM Install Observability MCP
echo [11/11] Installing Observability MCP (PostgreSQL)...
call npm install -g @modelcontextprotocol/server-postgres
if errorlevel 1 goto error

echo.
echo ============================================
echo   Installation Complete!
echo ============================================
echo.
echo All 10 MCP servers installed successfully.
echo.
echo Next Steps:
echo 1. Copy cline_mcp_config.json to your MCP config directory
echo 2. Read SDLC_MCP_GUIDE.md for detailed usage
echo 3. Start using MCPs in your IDE
echo.
echo Configuration Directory:
echo %APPDATA%\Cline\cline_mcp_config.json
echo.
pause
exit /b 0

:error
echo.
echo ERROR: Installation failed!
echo Please check the error message above.
pause
exit /b 1
