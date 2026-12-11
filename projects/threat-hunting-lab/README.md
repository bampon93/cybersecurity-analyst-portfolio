# Hypothesis-Led Threat Hunting Lab

## Hunt question

Are PowerShell processes launched by Office applications using encoded-command patterns on endpoints?

## Hypothesis

A small subset of PowerShell activity may be initiated by an Office process and use an encoded-command switch. This combination is worth review, but is not proof of malicious behavior.

## Contents

- endpoint-events.csv — fictional process events
- hunt.kql — Microsoft Defender XDR Advanced Hunting query
- hunt-report.md — scope, method, illustrative findings, limits, and next steps

## Method

1. State the hypothesis before querying.
2. Search a bounded time range and collect process, parent-process, account, device, and hash context.
3. Compare matching events to the synthetic fixture and known administrative activity.
4. Record findings and alternative explanations.
5. Recommend follow-up evidence rather than treating a query match as a verdict.

## Run in Defender

Use the query in hunt.kql in an authorized Microsoft Defender XDR Advanced Hunting environment with DeviceProcessEvents available. The CSV is a separate synthetic fixture for reading; it is not imported or queried by Defender automatically.

## Limitations

The fixture does not represent real tenant data. Encoded commands can be used by legitimate administration tools. Confirm script content, signer, parent process, user intent, device role, and related telemetry before escalating.