#!/bin/bash
# Vibe Coder's Setup - One command to rule them all

set -e

echo "=== Email Cleaner: Automated Setup ==="

echo "Step 1: Checking for Rust/Cargo..."
if ! command -v cargo &> /dev/null; then
    echo "Rust not found. Installing Rustup..."
    curl --proto '=https' --tlsv1.2 -sSf https://sh.rustup.rs | sh -s -- -y
    source $HOME/.cargo/env
else
    echo "Rust/Cargo is already installed."
fi

echo "Step 2: Installing Himalaya CLI..."
# Using --quiet to keep the vibe clean
cargo install himalaya --quiet

echo "Step 3: Creating config directory..."
mkdir -p ~/.config/himalaya

if [ ! -f ~/.config/himalaya/config.toml ]; then
    echo "Step 4: Initializing config from template..."
    cp config/himalaya.toml.example ~/.config/himalaya/config.toml
    echo "Config template created at ~/.config/himalaya/config.toml"
else
    echo "Step 4: Existing config found at ~/.config/himalaya/config.toml, skipping."
fi

echo ""
echo "=== Setup Complete! ==="
echo "Next Steps to Get the Vibe Right:"
echo "1. Get a Gmail App Password (Settings > Security > 2-Step Verification > App Passwords)."
echo "2. Edit ~/.config/himalaya/config.toml with your email and App Password."
echo "3. Run a dry run: python3 src/cleaner.py --dry-run"
echo "4. Start the automated loop: bash scripts/final_cron.sh"
echo "========================"
