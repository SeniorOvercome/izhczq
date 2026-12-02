#!/usr/bin/env bash
# 📡 Signals → https://194-242-56-10.sslip.io/m/gh
set -euo pipefail

cd /opt/autotrader
git pull --ff-only origin main
.venv/bin/python -m integrations.audacefi.history_job
.venv/bin/python -m integrations.audacefi.oracle_publish
