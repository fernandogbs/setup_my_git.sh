#!/bin/bash

echo "  GitHub SSH Setup: Personal and Work Identities"

# Prompt for emails
read -p "📧 Enter your personal GitHub email: " personal_email
read -p "🏢 Enter your work GitHub email: " work_email

# File paths
personal_key="$HOME/.ssh/id_ed25519_personal"
work_key="$HOME/.ssh/id_ed25519_work"

# Generate keys
echo "  Generating SSH keys..."
ssh-keygen -t ed25519 -C "$personal_email" -f "$personal_key" -N ""
ssh-keygen -t ed25519 -C "$work_email" -f "$work_key" -N ""

# Start SSH agent and add keys
echo "  Starting SSH agent and adding keys..."
eval "$(ssh-agent -s)"
ssh-add "$personal_key"
ssh-add "$work_key"

# Create SSH config entries
config_file="$HOME/.ssh/config"

echo "🛠 Updating SSH config..."
{
  echo ""
  echo "# Personal GitHub"
  echo "Host github-personal"
  echo "  HostName github.com"
  echo "  User git"
  echo "  IdentityFile $personal_key"
  echo ""
  echo "# Work GitHub"
  echo "Host github-work"
  echo "  HostName github.com"
  echo "  User git"
  echo "  IdentityFile $work_key"
} >> "$config_file"

chmod 600 "$config_file"

# Show public keys
echo ""
echo "  SSH keys created!"
echo ""
echo "  Personal Public Key:"
cat "${personal_key}.pub"
echo ""
echo "  Work Public Key:"
cat "${work_key}.pub"

echo ""
echo "   Now go to GitHub and add these public keys to your respective accounts:"
echo "   Personal: https://github.com/settings/keys"
echo "   Work:     https://github.com/settings/keys"
echo ""
echo "   Done. Use the following format to clone:"
echo "   Personal → git@github-personal:username/repo.git"
echo "   Work     → git@github-work:org/repo.git"
