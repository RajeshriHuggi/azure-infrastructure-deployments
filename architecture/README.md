# Target architecture (conceptual)

```mermaid
flowchart TD
 U[Users] --> F[Front Door]
 F --> A[Application Gateway WAF]
 A --> V[Application subnet VMs]
 V --> P[Private endpoints]
 P --> S[Storage]
 P --> K[Key Vault]
 D[Defender for Cloud] -. assessment .-> S
 W[Wiz if authorized] -. assessment .-> S
 M[Azure Monitor] -. telemetry .-> V
```
Not deployed. Front Door origin connectivity, DNS, TLS and network controls require separate design and validation.
