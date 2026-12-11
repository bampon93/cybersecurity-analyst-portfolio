# Phishing Email Triage

## Objective

Assess a fictional email using message content and header context, record evidence separately from inference, assign a risk rating, and recommend safe next steps.

## Sample

sample-email.eml is a fabricated training message. Its recipient, sender, domain, and link are fictional; the domain uses the reserved .invalid suffix. Do not open or browse the sample link.

## Analyst verdict

**Verdict:** Suspicious; treat as a phishing attempt until independently verified.  
**Confidence:** Moderate.  
**Risk:** High if the recipient enters credentials or approves an unexpected sign-in.

## Evidence

- The message uses urgency and asks the recipient to review direct-deposit details.
- The sender domain is an unfamiliar lookalike-style name and does not match a verified payroll portal.
- The displayed action directs the user to a fictional .invalid domain.
- The message requests sign-in details through a link rather than a known company workflow.

These indicators justify caution but do not prove who sent the message or whether a real account was affected.

## Recommended handling

1. Do not click the link or reply with credentials.
2. Verify the request using a known payroll contact method or bookmarked portal.
3. Report the message using the organization's approved process.
4. If the link was opened or credentials entered, notify the security team promptly and follow the organization's account-response steps.
5. Preserve the original message and headers for analysis.

## Scope limits

No live domain lookup, sandbox detonation, URL visit, or attachment analysis was performed. The sample is static and fictional.