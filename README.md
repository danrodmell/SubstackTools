# Email Cleaner: CLI-Fueled Inbox Liberation

## The Problem
Your inbox is a disaster. 100k+ emails, mostly junk, newsletters, and notifications. Mental bandwidth is leaking.

## The Solution
An automated email cleaning system that leverages `himalaya` (CLI email client) and Python scripts to nuke thousands of junk emails while preserving what matters.

## Project Structure
```text
email-cleaner/
├── config/
│   └── himalaya.toml.example    # Example himalaya configuration
├── scripts/
│   └── final_cron.sh           # Batch processing loop for continuous cleanup
├── src/
│   ├── cleaner.py              # Main workhorse script with pattern matching
│   └── sender_scan.py          # Targeted deletion for specific high-volume senders
└── README.md                   # You are here
```

## Key Features
- **Pattern-Based Deletion**: Matches sender domains, keywords, or newsletter patterns.
- **Personal Email Protection**: Automatically preserves emails from domains like `gmail.com`, `hotmail.com`, etc.
- **Checkpoint System**: Saves progress to resume if interrupted.
- **Batch Processing**: Designed to stay within system timeouts (e.g., 7-minute limits).
- **Multi-Folder Support**: Works on `INBOX`, `[Gmail]/Todos`, and custom folders.

## Prerequisites
- **Rust/Cargo**: For `himalaya` installation.
- **Python 3.9+**
- **Himalaya**: The CLI email client.
- **Gmail App Password**: If using Gmail.

## Setup
1. **Install Himalaya**: `cargo install himalaya`
2. **Configure**: Use `config/himalaya.toml.example` as a template for `~/.config/himalaya/config.toml`.
3. **Gmail Setup**: Enable 2FA and generate an App Password.

## Usage

### 1. Main Cleaner
Scans and deletes based on `PATTERNS` defined in the script.
```bash
python3 src/cleaner.py
```

### 2. Continuous Cleanup (Cron Loop)
Runs short batches every 2 minutes to handle large volumes without hitting timeouts.
```bash
bash scripts/final_cron.sh
```

### 3. Targeted Sender Scan
Aggressively deletes ALL emails from specific high-volume senders.
```bash
python3 src/sender_scan.py
```

## Results
- **Start**: 113,791 emails
- **End**: ~13,000 emails
- **Deleted**: 100,000+
- **Time**: ~4 hours (mostly automated)

## Safety First
- **Dry Run**: Always test patterns with a dry run if supported.
- **Personal Domains**: The script is hardcoded to protect common personal domains.
- **Trash Retention**: Gmail keeps deleted items for 30 days—act fast if you make a mistake!
