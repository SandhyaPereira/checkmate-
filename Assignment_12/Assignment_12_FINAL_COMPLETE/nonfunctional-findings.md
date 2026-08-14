# Non-Functional Findings
Accessibility:
1. Use persistent labels, not placeholder-only labels.
2. Provide visible keyboard focus.
3. Do not communicate errors by color alone.
4. Announce important validation/status updates to assistive technology.
5. Verify mobile reflow and usable touch targets.

Security:
Use OWASP ZAP baseline only on an authorized target.
Review security headers, cookie attributes, mixed content, information disclosure, and content-type issues.
Authorization/ownership rules require dedicated functional security tests.

Evidence integrity:
No numeric Lighthouse/axe score or ZAP report is fabricated because a deployed authorized JRP target is not available here.
