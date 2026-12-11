# Facilitator Guide

## Scenario

A fictional user has an unusual sign-in and a privileged role assignment appears shortly afterward. Later, a service-principal credential change expands the possible scope. The business relies on the application, so response choices require coordination.

## Before the exercise

- Assign a facilitator and note-taker.
- Tell participants all identities and events are fictional.
- State that no live systems, accounts, or credentials will be used.
- Provide the blank incident report template and a 60-minute timebox.

## During the exercise

Release the rows in scenario-injects.csv one at a time. Ask participants to explain what they know, what they suspect, and what evidence would change their decision. Do not reward a single containment answer; evaluate the reasoning, authorization, business impact, and documentation.

## Discussion prompts

- What is the confidence and severity at each point?
- Which identity, audit, endpoint, and application records are needed?
- How will the team confirm whether a role or credential change was approved?
- Who owns containment decisions and business communications?
- What could be lost by disabling an account or application immediately?
- How will the team monitor after recovery?

## Evaluation criteria

- Evidence is preserved and its source/time range recorded.
- Facts are separated from hypotheses.
- Response is escalated through defined roles.
- Containment options include operational impact and authorization.
- Recovery includes monitoring and a plan to revisit risk.
- Improvement actions have a named owner and due date.

## References

Use the organization's approved incident response plan. NIST SP 800-61 Rev. 3 provides current incident response recommendations within the CSF 2.0 risk-management context.