# Hunt Report: Office-Initiated Encoded PowerShell

**Hunt ID:** SIM-HUNT-001  
**Scope:** Fictional endpoint process events and a Defender Advanced Hunting query  
**Disposition:** Two synthetic records merit follow-up  
**Confidence:** Moderate that the process chain is unusual; no compromise conclusion

## Question and hypothesis

Could Office-launched PowerShell using an encoded-command switch indicate an unusual execution chain? The hypothesis is that this combination may identify activity worth investigating. It is not a claim that every match is malicious.

## Data and method

- Query: hunt.kql
- Defender table: DeviceProcessEvents
- Time range: 30 days in the example query
- Fixture: endpoint-events.csv, containing fictional process records

The query narrows the search to PowerShell processes with encoded-command indicators and an Office parent. It returns parent and child command-line context, device, account, and SHA256 when available.

## Illustrative fixture review

Two records for DEMO-ENDPOINT-01 show winword.exe as the parent of PowerShell, including a command line with a synthetic encoded token and a follow-on script path. The svc_deploy example is launched by ccmexec.exe and uses a named administration script; it is a useful benign comparison. These observations are from the included CSV fixture, not a live Defender query.

## Assessment

The Office-to-PowerShell chain is unusual enough to validate. The fixture does not include the document, script contents, file reputation, user confirmation, or endpoint timeline needed to determine intent.

## Follow-up

1. Retrieve the document and script through approved evidence-handling procedures.
2. Review process ancestry, file hashes, signer, download origin, and surrounding network events.
3. Confirm whether the user expected the document or workflow.
4. Search for the same script path, hash, parent process, and command-line pattern on other endpoints.
5. Record benign explanations and tune exclusions only when supported by owner and change context.

## ATT&CK hypothesis

T1059.001 (PowerShell) is a useful investigation tag. The parent-child pattern alone does not establish adversary behavior.