# Windows Event Log Investigation

## Objective

Triage a small synthetic Windows Security event export, identify patterns that merit investigation, build a timeline, and record a defensible conclusion.

## Files

- ../../data/windows-security-events.csv — fictional event evidence
- analyze-events.ps1 — read-only summary script
- triage-notes.md — analyst notes and decision rationale
- expected-summary.md — example output shape and key observations

## Run

From the repository root, run:

    .\projects\windows-log-investigation\analyze-events.ps1

To point at another CSV with the same columns:

    .\projects\windows-log-investigation\analyze-events.ps1 -Path .\path\to\events.csv

The script uses Import-Csv and ConvertTo-Json, available in Windows PowerShell and PowerShell 7. It only reads the supplied CSV and writes the summary to the console.

## Investigation approach

1. Establish the time range and data source.
2. Group authentication failures by account, source IP, host, and time window.
3. Look for a successful logon after a burst of failures.
4. Review account creation, group membership, process creation, and audit-log clearing events.
5. Separate expected service activity from the higher-risk sequence.
6. State what is known, what is inferred, and what evidence is missing.

## Important limits

This is a crafted training scenario, not a forensic collection. Event 4625 alone does not prove password guessing, and the sample does not include logon type, process parent, account owner, MFA result, or change ticket. Confirm those details in a real investigation before containment decisions.