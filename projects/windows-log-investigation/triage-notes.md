# Triage Notes: Repeated Failures Followed by Success

**Scenario:** Repeated authentication failures and related account activity  
**Data:** Synthetic Windows Security CSV  
**Disposition:** Escalate for identity and endpoint validation  
**Confidence:** Moderate that the sequence is suspicious; insufficient evidence to attribute an actor or confirm compromise

## Key observations

- Five failed logons (Event ID 4625) target alex.taylor on DEMO-WS01 from 198.51.100.24 between 09:00 and 09:04 UTC.
- A successful logon (Event ID 4624) for the same account and source appears at 09:06 UTC.
- A user account is created at 09:08 UTC, group membership changes at 09:10 UTC, and the Security audit log is cleared at 09:13 UTC.
- A PowerShell process launch appears at 09:20 UTC.
- A separate svc_backup logon and failure from 192.0.2.18 are labeled expected service activity in this synthetic dataset.

## Timeline

| Time UTC | Event | Analyst interpretation |
|---|---|---|
| 09:00–09:04 | Five failed logons for alex.taylor | Repeated failures from one source; investigate account lockout and authentication context |
| 09:06 | Successful logon for alex.taylor from same source | Raises concern that credentials may have been accepted after the failure burst |
| 09:08 | helpdesk.temp account created | Verify approved change, creator identity, and account purpose |
| 09:10 | helpdesk.temp added to local Administrators | High-impact privilege change; validate authorization and scope |
| 09:13 | Security audit log cleared | Review surrounding telemetry and retention; may hinder reconstruction |
| 09:20 | PowerShell launched with encoded command | Inspect full command line, parent process, script block logs, and endpoint telemetry |

## Assessment

The close sequence of failed and successful logons followed by account creation, privilege change, audit-log clearing, and PowerShell execution warrants escalation. The dataset does not show who initiated each action, whether a change was approved, or whether the logons came from a legitimate VPN or managed device. Treat compromise as a working hypothesis, not a confirmed conclusion.

## Recommended next steps

1. Correlate with identity-provider sign-in, MFA, VPN, and endpoint detection records.
2. Confirm with the account owner and change records whether the account and group changes were authorized.
3. Review the created account's owner, enabled state, group memberships, and sign-in history.
4. Preserve relevant logs and endpoint evidence before making changes.
5. If policy and evidence support compromise, follow the organization's approved account containment and credential-reset process.
6. Search for the same source, account, host, and process indicators across other systems.

## ATT&CK hypotheses

- T1110 — Brute Force: repeated authentication failures could be consistent with guessing, but are not conclusive.
- T1078 — Valid Accounts: the successful logon may involve valid credentials; context is missing.
- T1098 — Account Manipulation: account or privilege changes may fit this behavior.
- T1070.001 — Clear Windows Event Logs: the audit-log clear event is relevant to this technique.
- T1059.001 — PowerShell: a PowerShell launch is present, but the command is not available for analysis.

These are investigation tags, not attribution.