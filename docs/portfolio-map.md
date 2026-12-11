# Portfolio Map

This repository demonstrates an analyst workflow from event evidence through threat hunting, detection, incident response, and communication.

| Stage | Repository artifact | Analyst question |
|---|---|---|
| Inspect Windows events | data/windows-security-events.csv and projects/windows-log-investigation/ | What happened, when, and to which account or system? |
| Build a timeline | projects/windows-timeline-builder/ | Can records be normalized for review while preserving source evidence? |
| Hunt endpoint behavior | projects/threat-hunting-lab/ | Does a defined hypothesis match endpoint process telemetry? |
| Investigate identity | projects/m365-identity-investigation/ | Do sign-ins and directory audit events suggest a related identity incident? |
| Detect | projects/sentinel-kql/, projects/sigma-detections/ | What behavior merits an alert, and how should it be tuned? |
| Validate | projects/detection-validation/ | What should alert, what should not, and what telemetry is missing? |
| Assess email | projects/phishing-triage/ | What evidence supports the verdict and what should the recipient do? |
| Respond and communicate | projects/incident-casebook/, projects/incident-response-tabletop/ | What is the impact, confidence, containment path, and next step? |

## Data conventions

- Usernames and hostnames are fictional.
- IP addresses use documentation ranges such as 198.51.100.0/24, 203.0.113.0/24, and 192.0.2.0/24.
- The phishing domain uses the reserved .invalid suffix.
- Sample timestamps are scenario data and do not represent actual incidents.
- Queries and rules need field mapping, baselining, and validation before production use.

## Review checklist

For each detection or case study, look for the data source, hypothesis, trigger condition, analyst interpretation, confidence, false-positive considerations, evidence gaps, and recommended response.