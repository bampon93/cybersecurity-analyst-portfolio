# Cybersecurity Analyst Portfolio

Hands-on analyst projects built with **synthetic data**. The work demonstrates investigation, threat hunting, detection logic, incident response, automation, and clear reporting.

> **Privacy:** Names, events, hosts, domains, and addresses in this repository are fictional or reserved for documentation. Do not upload employer data, credentials, personal information, or real incident evidence.

## Projects

| Project | What it demonstrates |
|---|---|
| [Windows Event Log Investigation](projects/windows-log-investigation/) | Triage synthetic Windows Security events and document a timeline |
| [Microsoft Sentinel KQL Detections](projects/sentinel-kql/) | Find repeated authentication failures, account changes, and suspicious sequences |
| [Sigma Detection Rules](projects/sigma-detections/) | Write portable Windows detections and document false positives |
| [Phishing Email Triage](projects/phishing-triage/) | Assess a fictional email using evidence and cautious conclusions |
| [Incident Casebook](projects/incident-casebook/) | Communicate findings, confidence, impact, and next steps |
| [Hypothesis-Led Threat Hunting](projects/threat-hunting-lab/) | Hunt for Office-initiated encoded PowerShell with Defender KQL |
| [Microsoft 365 Identity Investigation](projects/m365-identity-investigation/) | Review sign-in and directory audit events with synthetic data |
| [Incident Response Tabletop](projects/incident-response-tabletop/) | Practice escalation, evidence preservation, containment decisions, and after-action review |
| [Windows Event Timeline Builder](projects/windows-timeline-builder/) | Normalize event CSV rows with a PowerShell utility |
| [Detection Validation Scorecard](projects/detection-validation/) | Compare expected alert behavior, benign cases, and telemetry gaps |

## Suggested employer review path

1. Read the threat hunt report and its query.
2. Review the Microsoft 365 identity case and note how facts are separated from hypotheses.
3. Open the incident response tabletop and after-action template.
4. Compare the detection validation scorecard with the Sigma and KQL examples.
5. Review the PowerShell tools and synthetic event data.

## Skills shown

- Windows, Active Directory, and identity event analysis
- Microsoft Sentinel and Defender KQL
- Hypothesis-driven threat hunting
- Sigma detection authoring and ATT&CK mapping
- Incident triage, evidence handling, and response documentation
- PowerShell automation and timeline construction
- Phishing assessment, false-positive review, and clear reporting

## Repository layout

    data/                               Synthetic Windows Security events
    projects/windows-log-investigation/ Triage notes and PowerShell analyzer
    projects/sentinel-kql/              Sentinel query examples
    projects/sigma-detections/          Sigma rules
    projects/phishing-triage/            Fictional email and assessment
    projects/incident-casebook/          Simulated cases and report template
    projects/threat-hunting-lab/         Endpoint hunt, KQL, and report
    projects/m365-identity-investigation/ Synthetic sign-in and audit review
    projects/incident-response-tabletop/ Scenario injects and after-action form
    projects/windows-timeline-builder/   PowerShell timeline utility
    projects/detection-validation/       Static validation matrix

## Run the PowerShell examples

From the repository root, use Windows PowerShell 5.1 or PowerShell 7:

    .\projects\windows-log-investigation\analyze-events.ps1
    .\projects\windows-timeline-builder\build-timeline.ps1

The scripts read the supplied CSV files. The timeline builder emits rows to the PowerShell pipeline; pipe to Export-Csv only when you want a separate output file.

## Limitations

- This is a learning portfolio, not a production detection pack or proof of professional incident-response experience.
- Synthetic examples do not represent a real tenant or incident.
- Queries and rules need schema mapping, baselining, and validation before production use.
- ATT&CK mappings are investigation hypotheses, not proof of adversary behavior.
- No live tenant queries, containment actions, or destructive tests are performed by these projects.

## References

- [MITRE ATT&CK](https://attack.mitre.org/)
- [MITRE ATT&CK Detection Strategies](https://attack.mitre.org/detectionstrategies/)
- [Microsoft Defender Advanced Hunting](https://learn.microsoft.com/en-us/defender-xdr/advanced-hunting-overview)
- [NIST SP 800-61 Rev. 3](https://csrc.nist.gov/pubs/sp/800/61/r3/final)
- [Sigma rule specification](https://sigmahq.io/sigma-specification/specification/sigma-rules-specification.html)

## License

MIT. See [LICENSE](LICENSE).