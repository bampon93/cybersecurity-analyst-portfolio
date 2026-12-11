# Microsoft 365 Identity Investigation

## Objective

Investigate a fictional sequence of unusual sign-ins and directory audit events. Separate observed evidence from assumptions about whether the events belong to the same incident.

## Contents

- signins.csv — synthetic sign-in rows
- directory-audit.csv — synthetic directory audit rows
- investigation-report.md — findings, timeline, confidence, and response steps
- investigation.kql — sample Sentinel queries using SigninLogs and AuditLogs

## Analyst workflow

1. Confirm the user, time range, tenant, and sign-in/audit data sources.
2. Review result codes, IP, device, authentication requirement, and conditional access context.
3. Correlate audit events with the initiating actor and the target object.
4. Check for approved changes, service owners, and related alerts.
5. Recommend proportionate validation and containment based on evidence.

## Data notes

All user names use example.invalid, and addresses use documentation-only IP ranges. CSV fields are illustrative and are not an export from a Microsoft tenant. Schema and column availability vary by connector and configuration.

## Safety

Do not paste real sign-in logs, tokens, mailbox data, or tenant identifiers into this public repository.