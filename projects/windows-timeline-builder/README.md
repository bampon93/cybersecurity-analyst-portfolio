# Windows Event Timeline Builder

A small PowerShell utility that normalizes CSV event rows into a chronological timeline with a simple review priority. It complements the summary analyzer in windows-log-investigation.

## Run

From the repository root:

    .\projects\windows-timeline-builder\build-timeline.ps1

Use another CSV with the same column names:

    .\projects\windows-timeline-builder\build-timeline.ps1 -InputPath .\path\to\events.csv

Save output only when requested:

    .\projects\windows-timeline-builder\build-timeline.ps1 | Export-Csv .\timeline.csv -NoTypeInformation

## Expected columns

Timestamp, EventID, Computer, Account, IpAddress, Activity.

## Behavior and limits

The script reads the input CSV and emits normalized rows to the pipeline. It does not alter source evidence or perform containment. Priority is a triage aid based only on selected event IDs; it is not an incident severity decision. For real evidence, follow organizational acquisition, retention, access-control, and chain-of-custody procedures.