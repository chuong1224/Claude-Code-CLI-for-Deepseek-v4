[![Version](https://img.shields.io/badge/version-1.0.0-blue)](https://github.com/chuong1224/Claude-Code-CLI-for-Deepseek-v4)
[![License](https://img.shields.io/github/license/chuong1224/Claude-Code-CLI-for-Deepseek-v4)](LICENSE)
[![Last Commit](https://img.shields.io/github/last-commit/chuong1224/Claude-Code-CLI-for-Deepseek-v4)](https://github.com/chuong1224/Claude-Code-CLI-for-Deepseek-v4/commits/main)
[![GitHub Repo stars](https://img.shields.io/github/stars/chuong1224/Claude-Code-CLI-for-Deepseek-v4?style=social)](https://github.com/chuong1224/Claude-Code-CLI-for-Deepseek-v4/stargazers)

# Claude Code CLI for DeepSeek V4

> **Run Claude Code CLI using DeepSeek V4 as the AI backend — no Anthropic API key required.**  
> *Chạy Claude Code CLI với backend DeepSeek V4 — không cần API key Anthropic.*

---

## English

### Overview

This repository provides everything you need to configure [Claude Code CLI](https://github.com/anthropics/claude-code) (Anthropic's official coding agent) to work with **DeepSeek V4** models through the DeepSeek Anthropic-compatible endpoint. Setup takes **under 2 minutes**.

**Why?**
- ✅ **Cost-effective** — Use DeepSeek V4 instead of paid Anthropic API
- ✅ **Claude Code's agentic coding** — Same powerful agent loop, different backend
- ✅ **Massive context** — Up to 1M tokens with DeepSeek V4
- ✅ **Zero config hassle** — Just run one script and done

### Features

- 🪟 **Windows auto-setup** (`setup.ps1`) — One command in PowerShell
- 🐧 **macOS/Linux auto-setup** (`setup.sh`) — One command in terminal
- 🧠 **Model mapping** — Correct model routing between Claude Code and DeepSeek
- 🔧 **Manual setup guide** — For those who prefer step-by-step
- 💡 **Usage examples** — One-shot, interactive, and session modes

### Prerequisites

- **Node.js** 18+ ([install](https://nodejs.org/))
- **Claude Code CLI** installed globally:
  ```bash
  npm install -g @anthropic-ai/claude-code
  ```
- **DeepSeek API key** — Get one from [platform.deepseek.com](https://platform.deepseek.com/api_keys)

### Quick Start

**Windows (PowerShell):**
```powershell
iex (Invoke-RestMethod https://raw.githubusercontent.com/chuong1224/Claude-Code-CLI-for-Deepseek-v4/main/setup.ps1)
```

**macOS / Linux:**
```bash
curl -fsSL https://raw.githubusercontent.com/chuong1224/Claude-Code-CLI-for-Deepseek-v4/main/setup.sh | bash
```

### Manual Setup

Set these environment variables before running `claude`:

```bash
export ANTHROPIC_BASE_URL=https://api.deepseek.com/anthropic
export ANTHROPIC_API_KEY=sk-your-deepseek-api-key-here
```

Then run:
```bash
claude --print --bare --model "deepseek-v4-pro" "describe what you can do"
```

### Model Mapping

| Claude Code Model Request | DeepSeek Model | Use Case |
|---|---|---|
| `deepseek-chat` | `deepseek-v4-flash` | Default — fast, lightweight |
| `deepseek-v4-flash` | `deepseek-v4-flash` | Quick tasks, chat, simple code |
| `deepseek-v4-pro` | `deepseek-v4-pro` | Complex coding, refactoring |
| `claude-sonnet-4-6` | `deepseek-v4-flash` | Fallback compatibility |
| `deepseek-reasoner` | `deepseek-v4-flash` | Reasoning tasks |

### License

MIT License

---

## Tiếng Việt

### Tổng quan

Repository này cung cấp mọi thứ cần thiết để cấu hình [Claude Code CLI](https://github.com/anthropics/claude-code) (công cụ coding agent chính thức của Anthropic) hoạt động với các mô hình **DeepSeek V4** thông qua endpoint tương thích Anthropic của DeepSeek. Setup chỉ mất **dưới 2 phút**.

**Tại sao nên dùng?**
- ✅ **Tiết kiệm** — Dùng DeepSeek V4 thay vì API Anthropic tính phí cao
- ✅ **Agentic coding của Claude Code** — Giữ nguyên trải nghiệm, đổi backend
- ✅ **Context khổng lồ** — Lên đến 1M tokens với DeepSeek V4
- ✅ **Không cần config rườm rà** — Chạy một script là xong

### Tính năng

- 🪟 **Auto-setup cho Windows** (`setup.ps1`) — Một lệnh PowerShell
- 🐧 **Auto-setup cho macOS/Linux** (`setup.sh`) — Một lệnh terminal
- 🧠 **Model mapping** — Định tuyến model chính xác giữa Claude Code và DeepSeek
- 🔧 **Hướng dẫn thủ công** — Cho ai thích tự làm từng bước
- 💡 **Ví dụ sử dụng** — One-shot, interactive, và session modes

### Yêu cầu

- **Node.js** 18+ ([cài đặt](https://nodejs.org/))
- **Claude Code CLI** cài đặt global:
  ```bash
  npm install -g @anthropic-ai/claude-code
  ```
- **DeepSeek API key** — Lấy tại [platform.deepseek.com](https://platform.deepseek.com/api_keys)

### Cài đặt nhanh

**Windows (PowerShell):**
```powershell
iex (Invoke-RestMethod https://raw.githubusercontent.com/chuong1224/Claude-Code-CLI-for-Deepseek-v4/main/setup.ps1)
```

**macOS / Linux:**
```bash
curl -fsSL https://raw.githubusercontent.com/chuong1224/Claude-Code-CLI-for-Deepseek-v4/main/setup.sh | bash
```

Script sẽ:
1. Kiểm tra Node.js và Claude Code CLI
2. Hỏi nhập DeepSeek API key
3. Set biến môi trường (tạm thời hoặc vĩnh viễn)
4. Kiểm tra kết nối hoạt động

### Cài đặt thủ công

Set các biến môi trường trước khi chạy `claude`:

```bash
export ANTHROPIC_BASE_URL=https://api.deepseek.com/anthropic
export ANTHROPIC_API_KEY=sk-your-deepseek-api-key-here
```

Sau đó chạy:
```bash
claude --print --bare --model "deepseek-v4-pro" "describe what you can do"
```

### Ví dụ sử dụng

**One-shot (trả lời nhanh):**
```bash
claude --print --bare --model "deepseek-v4-pro" "Viết hàm Python merge hai sorted list"
```

**Interactive (phiên làm việc):**
```bash
claude --model "deepseek-v4-pro"
```

### Giấy phép

Giấy phép MIT

---

## Version History

| Version | Date       | Changes |
|---------|------------|---------|
| 1.0.0   | 2026-05-10 | Initial release |

---

*Repo: https://github.com/chuong1224/Claude-Code-CLI-for-Deepseek-v4* | *Licensed under [MIT](LICENSE)*
