# Defensive Security Challenge — Operation Ghostledger

A SOC Tier 2 analyst simulation completed as part of a defensive security training exercise.

## Overview
This project simulates a fictional payment-processing breach (VaultEdge Payments Ltd.) and walks through five challenges: log analysis and pipeline construction, forensic shell scripting, detection rule logic, live Nmap scanning, and a final multi-stage incident reconstruction with a closure report.

## Contents
- `Defensive_Security_Challenge_Report.docx` — full written report covering all five challenges, commands used, and findings
- `triage.sh` — script that checks a process log for exfiltration indicators per username
- `given_script.sh` — pre-written brute-force detection script (analyzed and executed as part of Challenge 2)
- `attack_chain.sh` — script that reconstructs the attack chain by IP, failure count, and breach status
- `closure_report.sh` — final incident closure report generator, consolidating findings from all challenges

## Environment
All commands were run on macOS using the native Terminal (zsh), with Nmap installed via Homebrew. No virtual machine was required.

## Author
Amal Ihsan A — RA2311030010296
