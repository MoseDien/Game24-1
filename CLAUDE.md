# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Repository Purpose

This repository contains a single shell script (`claude_code_env.sh`) that automates the installation and configuration of Claude Code CLI tool with custom API endpoint settings.

## Script Overview

**claude_code_env.sh** - Installation and configuration script for Claude Code with the following capabilities:

- Checks for Node.js installation (minimum version 18, installs version 22 if needed)
- Installs nvm (Node Version Manager v0.40.3) if Node.js is not present
- Installs the `@anthropic-ai/claude-code` npm package globally
- Configures Claude Code to use ZHIPU API instead of the default Anthropic API
- Sets up API configuration in `~/.claude/settings.json`
- Creates `~/.claude.json` with onboarding completion flag

## Configuration Details

The script configures Claude Code with the following environment variables in `~/.claude/settings.json`:

- `ANTHROPIC_AUTH_TOKEN`: User's ZHIPU API key
- `ANTHROPIC_BASE_URL`: `https://open.bigmodel.cn/api/anthropic` (ZHIPU API endpoint)
- `API_TIMEOUT_MS`: `3000000` (50 minutes)
- `CLAUDE_CODE_DISABLE_NONESSENTIAL_TRAFFIC`: `1`

## Usage

To execute the installation script:

```bash
bash claude_code_env.sh
```

The script will:
1. Check/install Node.js (via nvm)
2. Install Claude Code globally
3. Prompt for ZHIPU API key (get from https://open.bigmodel.cn/usercenter/proj-mgmt/apikeys)
4. Configure the Claude Code environment

## Platform Support

- Linux and macOS (Darwin)
- Requires internet connection for downloading nvm and npm packages
