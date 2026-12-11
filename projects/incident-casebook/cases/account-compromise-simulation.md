# Case: Possible Account Compromise

**Case ID:** SIM-IDENTITY-001  
**Severity:** High pending identity-owner validation  
**Status:** Escalated for validation  
**Confidence:** Moderate suspicion; compromise not confirmed

## Executive summary

Synthetic Windows events show five failed logons for alex.taylor from one documentation-range address, followed by a successful logon. Within minutes, a temporary account is created, added to a local privileged group, and the Security audit log is cleared. A later PowerShell process launch also appears. The combined sequence warrants investigation and prompt validation with identity and endpoint telemetry.

## Evidence and timeline

| UTC time | Evidence | Interpretation |
|---|---|---|
| 09:00–09:04 | Five Event ID 4625 records for alex.taylor from 198.51.100.24 | Repeated failures; determine source and authentication method |
| 09:06 | Event ID 4624 for the same account and address | Verify logon type, device, MFA, and network path |
| 09:08 | Event ID 4720 account creation | Confirm creator, owner, purpose, and change approval |
| 09:10 | Event ID 4732 group change | Confirm target group and authorization |
| 09:13 | Event ID 1102 audit log cleared | Preserve other telemetry and determine scope |
| 09:20 | PowerShell launch recorded | Obtain command line, parent process, and script-block telemetry |

## Assessment

A valid account may have been used after repeated failures, followed by account and privilege changes. This is a plausible compromise sequence, but the synthetic record does not establish causality or actor identity. The group-change and process details are incomplete.

## Response recommendations

- Correlate identity-provider, MFA, VPN, endpoint, and domain-controller evidence.
- Ask the account and system owners to validate the login and changes through a trusted channel.
- Preserve relevant logs and endpoint records.
- Follow approved containment procedures if corroborating evidence supports compromise.
- Review whether other accounts or systems show the same source or activity.
- Document decisions, timestamps, and approvals.

## ATT&CK hypotheses

T1110 (Brute Force), T1078 (Valid Accounts), T1098 (Account Manipulation), T1070.001 (Clear Windows Event Logs), and T1059.001 (PowerShell) may guide investigation. These mappings do not prove technique use.