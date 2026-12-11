# Microsoft Sentinel KQL Detections

These queries illustrate investigation and monitoring patterns for Windows Security events. They use the SecurityEvent table as a starting point; actual table availability and field names depend on the configured data connector and workspace schema.

## Included detections

1. Repeated failed logons by account and source in a ten-minute window.
2. Successful logon after a burst of failures.
3. Account creation, privilege-group membership changes, and audit-log clearing.

## Use

Paste one query at a time into the Microsoft Sentinel Logs experience after confirming that your workspace contains the referenced table and columns. Start with a narrow time range, inspect the raw events, and tune thresholds against normal activity.

## Tuning and triage

- Exclude known scanners or approved service accounts only after documenting the business owner and expected behavior.
- Add logon type, device, MFA, geography, and change-ticket context where available.
- Preserve the raw records associated with an alert.
- Treat ATT&CK labels as investigation context rather than a claim of confirmed adversary behavior.

The queries are examples for learning, not ready-made production analytics rules.