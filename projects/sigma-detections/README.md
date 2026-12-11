# Sigma Detection Rules

This folder contains portable Sigma examples for suspicious Windows activity. Rules are deliberately narrow so a reviewer can understand the source event, logic, and limits.

## Rules

- clear-windows-security-log.yml — Windows Security log clear event, Event ID 1102
- privileged-group-membership-change.yml — additions to common privileged groups, Event IDs 4728 and 4732
- powershell-encoded-command.yml — PowerShell process start with encoded-command indicators

## Review before use

- Confirm the log source, event IDs, field mappings, and Sigma processing pipeline for the target SIEM.
- Test against representative benign and suspicious events.
- Tune the privileged group names for the organization's language, domain, and role model.
- Event-level Sigma rules do not replace correlation logic. Repeated failures and success-after-failure patterns are represented in the KQL project.
- A rule match is an alert to investigate, not proof of malicious activity.

Each rule includes a MITRE ATT&CK hypothesis and a false-positive note.