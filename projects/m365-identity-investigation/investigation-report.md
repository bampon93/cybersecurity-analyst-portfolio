# Investigation Report: Possible Microsoft 365 Identity Compromise

**Case ID:** SIM-M365-001  
**Severity:** High pending owner and audit validation  
**Confidence:** Moderate concern; compromise not confirmed  
**Data:** Fictional CSV fixtures only

## Summary

The sample shows repeated failed sign-ins for alex.taylor@example.invalid from 203.0.113.55, followed by a successful sign-in from the same address. Two minutes later, an unfamiliar synthetic actor is shown adding a privileged role and changing service-principal credentials. The timing warrants investigation, but the dataset does not establish that the sign-in and audit events share the same actor or session.

## Timeline

| UTC time | Observation | What it supports |
|---|---|---|
| 09:00–09:03 | Four failed sign-ins from 203.0.113.55 | Authentication activity to review |
| 09:05 | Successful sign-in from the same address | Verify device, MFA, conditional access, and session details |
| 09:12 | Privileged Role Administrator assignment by unknown.admin@example.invalid | Validate role, target, actor, and approval |
| 09:15 | Service-principal credential addition by the same synthetic actor | Validate application owner, credential type, and approved change |

## Evidence versus hypothesis

**Observed in the fixture:** timestamps, user names, addresses, results, and audit activity listed above.

**Hypothesis:** the sign-in and directory changes may represent a related identity incident.

**Unknown:** whether MFA was satisfied, whether the source address was expected, whether the audit actor was compromised, whether the role or credential change was approved, and whether any resource was accessed.

## Recommended next steps

1. Review the native Entra sign-in and audit records, including correlation IDs, device identifiers, authentication details, and conditional access results.
2. Validate the role assignment and service-principal change with the responsible owners using a trusted channel.
3. Search for related sessions, token use, mailbox rules, application access, and other role changes.
4. Preserve records and follow approved identity containment steps if corroborating evidence supports compromise.
5. Record decisions, owners, timestamps, and customer or business impact.

## ATT&CK hypotheses

Valid Accounts (T1078) and Account Manipulation (T1098) may help organize follow-up questions. These labels are not attribution and do not establish malicious intent.

## Limitations

The CSV is fictional and does not match a guaranteed tenant export schema. Queries in investigation.kql are examples and have not been run against a tenant.