# Basic Usage Examples

After completing the setup, here are common ways to use Claude Code CLI with DeepSeek V4.

## One-shot mode (quick answers)

```bash
# Quick question (fast model)
claude --print --bare --model "deepseek-v4-flash" "What is the capital of Vietnam?"

# Complex coding (pro model)
claude --print --bare --model "deepseek-v4-pro" "Write a Python script that monitors a directory for new files"
```

## Interactive mode (conversational)

```bash
# Start an interactive session
claude --model "deepseek-v4-pro"
```

## File operations

```bash
# Ask to create a file
claude --print --bare --model "deepseek-v4-pro" "Create a Dockerfile for a Node.js Express app"

# Review code
claude --print --bare --model "deepseek-v4-pro" "Review this code for issues: $(cat myfile.js)"
```

## Session-based coding

```bash
# Start a persistent session
claude --model "deepseek-v4-pro"

# Inside Claude Code, you can:
# - Ask questions about your codebase
# - Request refactoring
# - Generate tests
# - Run commands
# - Edit files directly
```

## Shell integration

```powershell
# PowerShell one-liner
$env:ANTHROPIC_BASE_URL = "https://api.deepseek.com/anthropic"
$env:ANTHROPIC_API_KEY = "sk-your-key"
claude --print --bare --model "deepseek-v4-pro" "generate a gitignore for a Python project"
```

```bash
# Bash one-liner
ANTHROPIC_BASE_URL=https://api.deepseek.com/anthropic \
ANTHROPIC_API_KEY=sk-your-key \
claude --print --bare --model "deepseek-v4-pro" "explain this: $(cat complex_code.py)"
```
