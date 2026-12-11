# Detection Validation Scorecard

A repeatable review matrix for the portfolio's KQL and Sigma detections. It specifies what should alert, what should not, and what evidence is missing before a production decision.

## Contents

- validation-matrix.csv — synthetic positive and benign cases
- Related detections: projects/sentinel-kql/detections.kql, projects/sigma-detections/rules/, projects/threat-hunting-lab/hunt.kql, and projects/m365-identity-investigation/investigation.kql

## Review process

1. Identify the rule and the telemetry it requires.
2. Review the expected result for each scenario.
3. Check that benign cases do not trigger unnecessarily.
4. Record gaps, field mapping, and tuning ideas.
5. Repeat after a rule or parser change.

This is a documentation scorecard, not an automated test harness. The event examples are synthetic and do not prove a rule is effective in a live environment. A real validation process should use authorized test data and approved change controls.