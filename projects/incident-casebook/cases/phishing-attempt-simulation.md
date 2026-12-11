# Case: Payroll Details Email

**Case ID:** SIM-MAIL-001  
**Severity:** Medium; higher if credentials were submitted  
**Status:** User guidance and security reporting recommended  
**Confidence:** Moderate

## Executive summary

A fictional email creates urgency around direct-deposit details and links to a fictional .invalid domain. The sender and link are not verified. Treat the message as suspicious and verify the request through a known payroll channel.

## Observed evidence

- Urgent request to review payroll details the same day.
- Unfamiliar sender domain.
- Sign-in link uses a fictional domain unrelated to a verified service.
- No verified business context in the sample.

## Analyst actions

- Preserved the original sample and reviewed its visible headers.
- Did not open the link or submit data.
- Did not perform live domain reputation checks or attachment analysis.

## Recommended next steps

- Report using the organization's approved phishing-reporting process.
- Confirm the payroll request through a bookmarked portal or known contact.
- If the user entered credentials, promptly notify security and follow account-protection procedures.
- If the message was delivered to multiple people, search mail telemetry and follow the organization's response plan.

## Limitations

This is a static, fabricated email. Sender authentication results, delivery path, URL redirects, and recipient actions are not available.