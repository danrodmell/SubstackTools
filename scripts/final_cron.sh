#!/bin/bash
# Runs every 2 minutes, deletes ~250 emails per run
LOG="scripts/final_cron.log"

mkdir -p scripts

(
  while true; do
    echo "=== $(date '+%H:%M') BATCH ===" >> $LOG

    python3 << 'PYEOF'
import subprocess, json, time

PATTERNS = ['linkedin', 'twitter', 'facebook', 'instagram', 'reddit',
            'expedia', 'booking', 'airbnb', 'amazon', 'mercadolibre',
            'promocion', 'descuento', 'newsletter', 'noreply',
            'spotify', 'netflix', 'substack', 'tinder', 'bumble']

def match(e):
    try:
        f = e.get('from') or {}
        s = e.get('subject', '') or ''
        name = str(f.get('name', ''))
        addr = str(f.get('addr', ''))
        return any(p in (name + ' ' + addr + ' ' + s).lower() for p in PATTERNS)
    except: return False

def delete(ids):
    if ids:
        subprocess.run(['himalaya', 'message', 'delete', '--folder', 'INBOX'] + [str(i) for i in ids], capture_output=True, timeout=30)

total = 0
for p in range(1, 500):
    r = subprocess.run(['himalaya', 'envelope', 'list', '--folder', 'INBOX', '--page-size', '200', '--page', str(p), '--output', 'json'], capture_output=True, text=True, timeout=30)
    if r.returncode != 0: break
    try: envs = json.loads(r.stdout)
    except: continue
    ids = [e['id'] for e in envs if match(e)]
    if ids:
        delete(ids)
        total += len(ids)
    time.sleep(0.02)
    if total >= 250: break

print(f"Deleted: {total}")
PYEOF

    echo "=== Sleeping 120s ===" >> $LOG
    sleep 120
  done
) &
