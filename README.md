# Claude Code CLI for DeepSeek V4 🚀

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](LICENSE)

**Run Claude Code CLI using DeepSeek V4 as the AI backend — no Anthropic API key required!**

This repo provides everything you need to configure [Claude Code CLI](https://github.com/anthropics/claude-code) (Anthropic's official coding agent) to work with **DeepSeek V4** models through the DeepSeek Anthropic-compatible endpoint. Setup takes **under 2 minutes**.

## ✨ Why?

- ✅ **Free/cheap** — Use DeepSeek V4 instead of paid Anthropic API
- ✅ **Claude Code's agentic coding** — Same powerful agent loop, different (better) backend
- ✅ **Massive context** — Up to 1M tokens with DeepSeek V4 Flash / Pro
- ✅ **Zero config hassle** — Just run one script and you're done

## 🚀 Quick Start

### Prerequisites

- **Node.js** 18+ ([install](https://nodejs.org/))
- **Claude Code CLI** installed globally:
  ```bash
  npm install -g @anthropic-ai/claude-code
  ```
- **DeepSeek API key** — Get one from [platform.deepseek.com](https://platform.deepseek.com/api_keys)

### Windows

Open **PowerShell** as Administrator and run:

```powershell
Set-ExecutionPolicy -ExecutionPolicy RemoteSigned -Scope CurrentUser -Force
iex (Invoke-RestMethod https://raw.githubusercontent.com/chuong1224/Claude-Code-CLI-for-Deepseek-v4/main/setup.ps1)
```

### macOS / Linux

```bash
curl -fsSL https://raw.githubusercontent.com/chuong1224/Claude-Code-CLI-for-Deepseek-v4/main/setup.sh | bash
```

### What the script does:

1. Sets the `ANTHROPIC_BASE_URL` environment variable to DeepSeek's Anthropic-compatible endpoint
2. Sets the `ANTHROPIC_API_KEY` environment variable to your DeepSeek key
3. Verifies everything works with a test prompt

> **Note:** Environment variables set by the script are **session-only**. To make them permanent, add them to your shell profile (`.bashrc`, `.zshrc`, or Windows Environment Variables).

## 🔧 Manual Setup

If you prefer to configure manually, here's all you need:

### 1. Set environment variables

**Windows (PowerShell):**
```powershell
set ANTHROPIC_BASE_URL=https://api.deepseek.com/anthropic
set ANTHROPIC_API_KEY=sk-your-deepseek-api-key-here
```

**macOS / Linux:**
```bash
export ANTHROPIC_BASE_URL=https://api.deepseek.com/anthropic
export ANTHROPIC_API_KEY=sk-your-deepseek-api-key-here
```

### 2. Run Claude Code

```bash
claude --print --model "deepseek-v4-pro" "describe what you can do"
```

## 🧠 Model Mapping

When Claude Code CLI sends model requests, DeepSeek's endpoint maps them as follows:

| Claude Code Model Request | DeepSeek Model | Use Case |
|---|---|---|
| `deepseek-chat` | `deepseek-v4-flash` | Default — fast, lightweight |
| `deepseek-v4-flash` | `deepseek-v4-flash` | Quick tasks, chat, simple code |
| `deepseek-v4-pro` | `deepseek-v4-pro` | Complex coding, refactoring |
| `claude-sonnet-4-6` | `deepseek-v4-flash` | Fallback compatibility |
| `deepseek-reasoner` | `deepseek-v4-flash` | Reasoning tasks |

> **Pro tip:** For serious coding work, always pass `--model "deepseek-v4-pro"` for better results.

## 📋 Example Usage

### One-shot mode (best for scripting)

```bash
claude --print --bare --model "deepseek-v4-pro" "Write a Python function to merge two sorted lists"
```

The `--bare` flag bypasses OAuth and uses the API key directly.

### Interactive session

```bash
claude --model "deepseek-v4-pro"
```

### With custom system prompt

```bash
claude --model "deepseek-v4-pro" --prompt "You are an expert Python developer. Be concise."
```

## ⚠️ Important Notes

- **`--bare` mode** is required to skip OAuth and use API key authentication
- DeepSeek V4 Pro is recommended for complex coding tasks
- Context window: Flash = **1M tokens**, Pro = **1M tokens** (with certain limits)
- API keys should be kept private — add them to `.env`, never commit them

## ❓ FAQ

**Q: Is DeepSeek V4 compatible with all Claude Code features?**
A: Most features work, including autonomous coding, file editing, and bash commands. Some Claude-specific features may not be available.

**Q: How much does it cost?**
A: DeepSeek's pricing is significantly cheaper than Anthropic's. Check [DeepSeek Pricing](https://platform.deepseek.com/usage) for current rates.

**Q: What if I get rate limited?**
A: DeepSeek has rate limits based on your API key tier. For heavy usage, consider upgrading your DeepSeek account.

## 📄 License

MIT
