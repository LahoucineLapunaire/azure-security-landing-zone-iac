# Introduction

azure-security-landing-zone-iac is an evolving, portfolio-grade Azure Zero-Trust landing zone and security baseline implemented as code. It combines Terraform modules, Hub-and-Spoke networking, Private Endpoints/DNS, Entra ID RBAC + OIDC CI/CD, Azure Policy guardrails, Checkov/TFLint gates, Defender CSPM, and Microsoft Sentinel KQL/SOAR controls

# Skills Involved
- Cloud Security & IaC: Least-privilege Terraform, state hygiene, drift awareness.
-  DevSecOps & Supply Chain: Fail-closed Checkov/TFLint gates, Dependabot, OIDC passwordless auth.
- Zero-Trust Azure Architecture: Segmentation, Private Endpoints, Private DNS troubleshooting, Managed Identities, Key Vault boundaries.
- Detection & Governance: STRIDE threat modeling, KQL/SOAR rules, and SC-500 / ISO 27001-ready evidence.

## Milestones & Roadmap

| Milestone | Scope | Primary Branch | Status | Evidence / Deliverable |
| :--- | :--- | :--- | :--- | :--- |
| **M1 — Repo & CI Gates** | Folder structure, `.gitignore`, MIT `LICENSE`, Dependabot, fail-closed Checkov workflow, intentional Red-X → Green-X test | `feat/init-repo-and-ci` | In Progress | PR check logs + `docs/validation-walkthrough.md` |
| **M2 — Auth & State** | Passwordless OIDC GitHub Actions federation, protected environments, remote Terraform state hygiene | `feat/oidc-and-remote-state` | Planned | Workflow run + `docs/threat-model.md` |
| **M3 — Network & DNS** | Hub-and-Spoke VNets, NSGs/segmentation, Private Endpoints, Private DNS zones, DNS failure-mode notes | `feat/hub-spoke-vnet` | Planned | `docs/architecture-diagram/` + Terraform module |
| **M4 — Identity & Secrets** | Entra ID RBAC, Managed Identities, Key Vault boundaries & access policies | `feat/identity-and-keyvault` | Planned | RBAC matrix + Terraform module |
| **M5 — Policy & CSPM** | Azure Policy `Deny` guardrails, TFLint rules, Defender for Cloud CSPM baseline | `feat/policy-and-cspm` | Planned | Policy denial screenshot in walkthrough |
| **M6 — Detection & SOAR** | Microsoft Sentinel KQL analytics rules, STRIDE threat model mapping, SOAR Logic App playbook | `feat/sentinel-soar` | Planned | `sentinel-rules/` + alert validation notes |
| **M7 — Governance & Release** | ISO 27001 / SC-500 control mapping, FinOps `terraform destroy` verification, `v1.0.0` tag | `docs/release-baseline` | Planned | Release tag + full walkthrough |
