# Example Summary

The analyzer emits JSON with the total event count, counts by Event ID, failures grouped by account and source IP, and higher-interest event rows.

For the included sample data, the key review points are:

- Event ID 4625 appears six times across the full file. Five entries belong to the repeated-failure scenario; one is labeled expected service activity.
- Event IDs 4624, 4720, 4732, 1102, and 4688 appear in the sample.
- alex.taylor has five failures from 198.51.100.24.
- The sample then shows a successful logon for the same account and address, followed by account creation, privilege change, audit-log clearing, and PowerShell execution.

The output is a triage aid. It does not decide that an account is compromised or automatically take response actions.