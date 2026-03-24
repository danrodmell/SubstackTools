#!/usr/bin/env python3
"""
Complete scan for specific senders: VIF, 20VC, The League, Bumble, Tinder, Reddit, Bankless
Deletes ALL emails from these senders (regardless of date).
"""
import subprocess, json, time
from pathlib import Path

SENDERS = ["vif", "vif.vc", "20vc", "20.vc", "the 20vc",
           "theleague", "the league", "league app",
           "bumble", "bumble.com", "tinder", "tinder.com",
           "reddit", "reddit.com", "redditmail", "bankless", "bankless.com"]

LOG_FILE = Path("sender_scan.log")

def log(msg):
    timestamp = time.strftime("%Y-%m-%d %H:%M:%S")
    print(f"[{timestamp}] {msg}")

def matches_sender(env):
    f = env.get("from") or {}
    name = (f.get("name") or "").lower()
    addr = (f.get("addr") or "").lower()
    combined = f"{name} {addr}"
    return any(s in combined for s in SENDERS)

def delete_batch(folder, ids):
    if not ids: return 0
    r = subprocess.run(["himalaya", "message", "delete", "--folder", folder] + [str(i) for i in ids], capture_output=True, text=True, timeout=30)
    return len(ids) if r.returncode == 0 else 0

def main():
    folders = ["INBOX", "[Gmail]/Todos"]
    for folder in folders:
        log(f"Scanning {folder} for targeted senders...")
        for page in range(1, 500):
            r = subprocess.run(['himalaya', 'envelope', 'list', '--folder', folder, 
                              '--page-size', '200', '--page', str(page), '--output', 'json'], 
                             capture_output=True, text=True, timeout=30)
            if r.returncode != 0: break
            try:
                envs = json.loads(r.stdout)
            except: continue
            
            if not envs: break
            
            ids = [e['id'] for e in envs if matches_sender(e)]
            if ids:
                deleted = delete_batch(folder, ids)
                log(f"Deleted {deleted} targeted emails from {folder}")
            
            time.sleep(0.1)

if __name__ == "__main__":
    main()
