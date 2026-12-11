# Portfolio Map

This repository demonstrates an analyst workflow from raw event evidence through detection and communication.

| Stage | Repository artifact | Analyst question |
|---|---|---|
| Inspect evidence | data/windows-security-events.csv | What happened, when, and to which account or system? |
| Summarize | projects/windows-log-investigation/analyze-events.ps1 | Can repetitive event review be made faster and consistent? |
| Detect | projects/sentinel-kql/detections.kql and projects/sigma-detections/rules/ | What behavior should generate an alert, and how should it be tuned? |
| Assess | projects/phishing-triage/ | What evidence supports the verdict and what should the recipient do? |
| Respond and communicate | projects/incident-casebook/ | What is the impact, confidence, containment path, and next step? |

## Data conventions

- Usernames and hostnames are fictional.
- IP addresses use documentation ranges such as 198.51.100.0/24 and 203.0.113.0/24.
- The phishing domain uses the reserved .invalid suffix.
- Sample timestamps are scenario data and do not represent an actual incident.
- Queries and rules need field mapping, baselining, and validation before production use.

## Review checklist

For each detection or case study, look for the data source, trigger condition, analyst interpretation, confidence, false-positive considerations, and recommended response.