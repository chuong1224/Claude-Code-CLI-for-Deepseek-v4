#!/usr/bin/env bash
set -euo pipefail

# ============================================================
# Claude Code CLI for DeepSeek V4 - macOS/Linux Setup Script
# ============================================================

BOLD='\033[1m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
CYAN='\033[0;36m'
RED='\033[0;31m'
GRAY='\033[0;90m'
NC='\033[0m' # No Color

echo -e "${CYAN}╔══════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║  Claude Code CLI for DeepSeek V4 - Setup    ║${NC}"
echo -e "${CYAN}╚══════════════════════════════════════════════╝${NC}"
echo ""

# 1. Check prerequisites
echo -e "${YELLOW}[1/4] Checking prerequisites...${NC}"

if ! command -v node &> /dev/null; then
    echo -e "${RED}✗ Node.js not found. Please install Node.js 18+${NC}"
    echo "  macOS: brew install node"
    echo "  Linux: https://nodejs.org/"
    exit 1
fi
echo -e "${GREEN}✓ Node.js $(node --version)${NC}"

if ! command -v claude &> /dev/null; then
    echo -e "${YELLOW}⚠ Claude Code CLI not found. Installing...${NC}"
    npm install -g @anthropic-ai/claude-code || {
        echo -e "${RED}✗ Failed to install Claude Code CLI. Try: npm install -g @anthropic-ai/claude-code${NC}"
        exit 1
    }
    echo -e "${GREEN}✓ Claude Code CLI installed${NC}"
else
    echo -e "${GREEN}✓ Claude Code CLI found${NC}"
fi

# 2. Get DeepSeek API key
echo ""
echo -e "${YELLOW}[2/4] Configuring DeepSeek API key...${NC}"

API_KEY="${ANTHROPIC_API_KEY:-}"
if [ -z "$API_KEY" ]; then
    read -p "Enter your DeepSeek API key (sk-...): " API_KEY
    if [ -z "$API_KEY" ]; then
        echo -e "${RED}✗ API key is required. Get one at: https://platform.deepseek.com/api_keys${NC}"
        exit 1
    fi
fi

# 3. Set environment variables
echo ""
echo -e "${YELLOW}[3/4] Setting environment variables...${NC}"

export ANTHROPIC_BASE_URL="https://api.deepseek.com/anthropic"
export ANTHROPIC_API_KEY="$API_KEY"

# Offer to make persistent
read -p "Add these to your shell profile (~/.zshrc or ~/.bashrc)? (y/n, default: n): " PERSIST
if [ "$PERSIST" = "y" ]; then
    PROFILE_FILE=""
    if [ -n "$ZSH_VERSION" ]; then
        PROFILE_FILE="$HOME/.zshrc"
    elif [ -n "$BASH_VERSION" ]; then
        PROFILE_FILE="$HOME/.bashrc"
    else
        PROFILE_FILE="$HOME/.profile"
    fi

    {
        echo ""
        echo "# Claude Code CLI for DeepSeek V4"
        echo "export ANTHROPIC_BASE_URL=https://api.deepseek.com/anthropic"
        echo "export ANTHROPIC_API_KEY=$API_KEY"
    } >> "$PROFILE_FILE"

    echo -e "${GREEN}✓ Variables saved to $PROFILE_FILE${NC}"
    echo -e "${GRAY}  Run: source $PROFILE_FILE${NC}"
else
    echo -e "${CYAN}ℹ Variables are set for this session only${NC}"
fi

# 4. Test the setup
echo ""
echo -e "${YELLOW}[4/4] Testing setup...${NC}"

if RESULT=$(claude --print --bare --model "deepseek-v4-flash" "Say 'Hello from DeepSeek V4!' and nothing else" 2>&1); then
    echo -e "${GREEN}✓ DeepSeek V4 is working!${NC}"
    echo -e "${GRAY}  Response: $RESULT${NC}"
else
    echo -e "${YELLOW}⚠ Test failed. Check your API key and network.${NC}"
    echo -e "${RED}  Error: $RESULT${NC}"
fi

echo ""
echo -e "${CYAN}╔══════════════════════════════════════════════╗${NC}"
echo -e "${CYAN}║  Setup complete! 🎉                          ║${NC}"
echo -e "${CYAN}║                                              ║${NC}"
echo -e "${CYAN}║  Try it:                                     ║${NC}"
echo -e "${CYAN}║  claude --model deepseek-v4-pro              ║${NC}"
echo -e "${CYAN}╚══════════════════════════════════════════════╝${NC}"
