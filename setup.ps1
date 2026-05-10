<#
.SYNOPSIS
    Claude Code CLI for DeepSeek V4 - Windows Setup Script
.DESCRIPTION
    Configures Claude Code CLI to use DeepSeek V4 as the AI backend.
    Sets ANTHROPIC_BASE_URL and ANTHROPIC_API_KEY environment variables.
#>

$ErrorActionPreference = "Stop"
$Host.UI.RawUI.WindowTitle = "Claude Code CLI for DeepSeek V4 - Setup"

Write-Host "╔══════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  Claude Code CLI for DeepSeek V4 - Setup    ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════╝" -ForegroundColor Cyan
Write-Host ""

# 1. Check prerequisites
Write-Host "[1/4] Checking prerequisites..." -ForegroundColor Yellow

$hasNode = Get-Command node -ErrorAction SilentlyContinue
if (-not $hasNode) {
    Write-Host "✗ Node.js not found. Please install Node.js 18+ from: https://nodejs.org/" -ForegroundColor Red
    exit 1
}
Write-Host "✓ Node.js $($node --version)" -ForegroundColor Green

$hasClaude = Get-Command claude -ErrorAction SilentlyContinue
if (-not $hasClaude) {
    Write-Host "⚠ Claude Code CLI not found. Installing..." -ForegroundColor Yellow
    try {
        npm install -g @anthropic-ai/claude-code
        Write-Host "✓ Claude Code CLI installed" -ForegroundColor Green
    } catch {
        Write-Host "✗ Failed to install Claude Code CLI. Try: npm install -g @anthropic-ai/claude-code" -ForegroundColor Red
        exit 1
    }
} else {
    Write-Host "✓ Claude Code CLI found" -ForegroundColor Green
}

# 2. Get DeepSeek API key
Write-Host ""
Write-Host "[2/4] Configuring DeepSeek API key..." -ForegroundColor Yellow

$apiKey = $env:ANTHROPIC_API_KEY
if (-not $apiKey) {
    $apiKey = Read-Host "Enter your DeepSeek API key (sk-...)"
    if (-not $apiKey) {
        Write-Host "✗ API key is required. Get one at: https://platform.deepseek.com/api_keys" -ForegroundColor Red
        exit 1
    }
}

# 3. Set environment variables
Write-Host ""
Write-Host "[3/4] Setting environment variables..." -ForegroundColor Yellow

$env:ANTHROPIC_BASE_URL = "https://api.deepseek.com/anthropic"
$env:ANTHROPIC_API_KEY = $apiKey

# Offer to make persistent
$persist = Read-Host "Make these environment variables permanent? (y/n, default: n)"
if ($persist -eq "y") {
    [Environment]::SetEnvironmentVariable("ANTHROPIC_BASE_URL", "https://api.deepseek.com/anthropic", "User")
    [Environment]::SetEnvironmentVariable("ANTHROPIC_API_KEY", $apiKey, "User")
    Write-Host "✓ Environment variables saved permanently" -ForegroundColor Green
} else {
    Write-Host "ℹ Variables are set for this session only" -ForegroundColor Cyan
}

# 4. Test the setup
Write-Host ""
Write-Host "[4/4] Testing setup..." -ForegroundColor Yellow

try {
    $result = claude --print --bare --model "deepseek-v4-flash" "Say 'Hello from DeepSeek V4!' and nothing else" 2>&1
    Write-Host "✓ DeepSeek V4 is working!" -ForegroundColor Green
    Write-Host "  Response: $result" -ForegroundColor Gray
} catch {
    Write-Host "⚠ Test failed. Check your API key and network connection." -ForegroundColor Yellow
    Write-Host "  Error: $_" -ForegroundColor Red
}

Write-Host ""
Write-Host "╔══════════════════════════════════════════════╗" -ForegroundColor Cyan
Write-Host "║  Setup complete! 🎉                          ║" -ForegroundColor Cyan
Write-Host "║                                              ║" -ForegroundColor Cyan
Write-Host "║  Try it:                                     ║" -ForegroundColor Cyan
Write-Host "║  claude --model deepseek-v4-pro              ║" -ForegroundColor Cyan
Write-Host "╚══════════════════════════════════════════════╝" -ForegroundColor Cyan
