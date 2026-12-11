# Cybersecurity Analyst Portfolio

A hands-on portfolio of analyst workflows built with **synthetic data**. It focuses on alert triage, identity and Windows log analysis, detection logic, incident documentation, and clear recommendations.

> **Safety and privacy:** Every event, email, user, IP address, and hostname in this repository is fictional or reserved for documentation. Do not place employer data, credentials, personal information, or real incident evidence in this repo.

## Projects

| Project | What it demonstrates |
|---|---|
| [Windows Event Log Investigation](projects/windows-log-investigation/) | Triage and timeline analysis of synthetic Windows Security events, with a PowerShell summary script |
| [Microsoft Sentinel KQL Detections](projects/sentinel-kql/) | Queries for authentication patterns, account changes, and suspicious activity |
| [Sigma Detection Rules](projects/sigma-detections/) | Portable detections for Windows event logs with rationale and tuning guidance |
| [Phishing Email Triage](projects/phishing-triage/) | Evidence-based assessment of a fictional phishing message |
| [Incident Casebook](projects/incident-casebook/) | Structured investigation notes, severity rationale, response steps, and report templates |

## Suggested review path

1. Start with the Windows log investigation and inspect the CSV evidence.
2. Review the PowerShell script and its sample output.
3. Compare the KQL and Sigma detections against the event patterns.
4. Read the incident case studies to see how technical findings become operational recommendations.

## Skills shown

- Windows and identity event analysis
- Alert triage and event timeline construction
- Microsoft Sentinel KQL query writing
- Sigma detection authoring and ATT&CK mapping
- Phishing analysis and risk assessment
- PowerShell automation
- Incident communication and documentation

## Repository layout

```text
data/                         Synthetic Windows Security events
projects/
  windows-log-investigation/  Triage notes and PowerShell analyzer
  sentinel-kql/               KQL detections and tuning notes
  sigma-detections/            Sigma rules and examples
  phishing-triage/             Fictional email and analyst assessment
  incident-casebook/           Case studies and reusable report template
docs/                          Portfolio map and references
```

## Run the PowerShell analyzer

On Windows PowerShell 5.1 or PowerShell 7:

```powershell
.\projects\windows-log-investigation\analyze-events.ps1
```

To analyze a different CSV that uses the same columns:

```powershell
.\projects\windows-log-investigation\analyze-events.ps1 -Path .\path\to\events.csv
```

The script reads data and prints a summary. It does not modify systems, query a live environment, or transmit data.

## Limitations

- This is a learning portfolio, not a production detection pack.
- The sample data is small and intentionally simplified; real environments require baselining, normalization, access controls, and validation against local telemetry.
- ATT&CK mappings are analyst hypotheses about behavior, not proof that an adversary used a technique.
- Sentinel query table and field availability depends on connector configuration and ingestion.

## References

- [MITRE ATT&CK](https://attack.mitre.org/)
- [Microsoft Sentinel KQL common tasks](https://learn.microsoft.com/en-us/kusto/query/tutorials/common-tasks-microsoft-sentinel)
- [Investigate Microsoft Sentinel incidents](https://learn.microsoft.com/en-us/azure/sentinel/investigate-incidents)
- [Sigma rule specification](https://sigmahq.io/sigma-specification/specification/sigma-rules-specification.html)

## License

MIT. See [LICENSE](LICENSE).