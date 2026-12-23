# Wiz cloud security — planned integration

Wiz is a CNAPP. Scope may include CSPM, workload vulnerabilities, CIEM, data exposure and IaC scanning depending on entitlement.

## Authorized onboarding
1. Obtain an approved Wiz environment and Azure lab subscription.
2. Follow the tenant-specific Wiz Azure connector onboarding instructions; review requested permissions with the security owner.
3. Restrict scope to approved lab resources; do not publish credentials or connector IDs.
4. Confirm inventory ingestion and assessment coverage.
5. Review storage findings, prioritize exposure and privilege risks, remediate via IaC, then rescan.
6. Record redacted evidence and cleanup or disconnect using approved procedures.

## Expected checks (not observed findings)
Public network access, anonymous blob access, minimum TLS, shared-key access, private endpoints, excessive roles and diagnostic settings. Actual rule names and availability depend on Wiz configuration.

Status: no Wiz access verified, no scans run.
