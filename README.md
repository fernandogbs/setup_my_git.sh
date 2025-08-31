# 🔐 GitHub SSH Key Setup Script

This script helps you quickly set up two separate SSH keys for GitHub:

- **Personal GitHub account**
- **Work GitHub account**

It generates SSH keys, configures the SSH agent, and updates your SSH config file to manage multiple GitHub identities cleanly.

---

## 🚀 Features

- Generate separate SSH keys for personal and work GitHub accounts
- Add keys to the SSH agent
- Update `~/.ssh/config` with proper host aliases
- Output public keys for easy copy-paste into GitHub
- Supports custom email addresses

---

## 🛠 How to Use

### 1. Clone or download this repo

Or just copy the script file into your system.

### 2. Make the script executable

```bash
chmod +x setup_github_ssh.sh
