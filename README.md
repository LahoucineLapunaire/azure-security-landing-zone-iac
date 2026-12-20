# Introduction

azure-security-landing-zone-iac is an evolving, portfolio-grade Azure Zero-Trust landing zone and security baseline implemented as code. It combines Terraform modules, Hub-and-Spoke networking, Private Endpoints/DNS, Entra ID RBAC + OIDC CI/CD, Azure Policy guardrails, Checkov/TFLint gates, Defender CSPM, and Microsoft Sentinel KQL/SOAR controls

# Skills Involved
- Cloud Security & IaC: Least-privilege Terraform, state hygiene, drift awareness.
-  DevSecOps & Supply Chain: Fail-closed Checkov/TFLint gates, Dependabot, OIDC passwordless auth.
- Zero-Trust Azure Architecture: Segmentation, Private Endpoints, Private DNS troubleshooting, Managed Identities, Key Vault boundaries.
- Detection & Governance: STRIDE threat modeling, KQL/SOAR rules, and SC-500 / ISO 27001-ready evidence.

# Milestones & Roadmap

| Milestone | Scope | Primary Branch | Status | Evidence / Deliverable |
| :--- | :--- | :--- | :--- | :--- |
| **M1 — Repo & CI Gates** | Folder structure, `.gitignore`, MIT `LICENSE`, Dependabot, fail-closed Checkov workflow, intentional Red-X → Green-X test | `feat/init-repo-and-ci` | In Progress | PR check logs + `docs/validation-walkthrough.md` |
| **M2 — Auth & State** | Passwordless OIDC GitHub Actions federation, protected environments, remote Terraform state hygiene | `feat/oidc-and-remote-state` | Planned | Workflow run + `docs/threat-model.md` |
| **M3 — Network & DNS** | Hub-and-Spoke VNets, NSGs/segmentation, Private Endpoints, Private DNS zones, DNS failure-mode notes | `feat/hub-spoke-vnet` | Planned | `docs/architecture-diagram/` + Terraform module |
| **M4 — Identity & Secrets** | Entra ID RBAC, Managed Identities, Key Vault boundaries & access policies | `feat/identity-and-keyvault` | Planned | RBAC matrix + Terraform module |
| **M5 — Policy & CSPM** | Azure Policy `Deny` guardrails, TFLint rules, Defender for Cloud CSPM baseline | `feat/policy-and-cspm` | Planned | Policy denial screenshot in walkthrough |
| **M6 — Detection & SOAR** | Microsoft Sentinel KQL analytics rules, STRIDE threat model mapping, SOAR Logic App playbook | `feat/sentinel-soar` | Planned | `sentinel-rules/` + alert validation notes |
| **M7 — Governance & Release** | ISO 27001 / SC-500 control mapping, FinOps `terraform destroy` verification, `v1.0.0` tag | `docs/release-baseline` | Planned | Release tag + full walkthrough |

# Conventional Commits

Conventional Commits is a lightweight specification for writing consistent, machine-readable commit messages. It makes changelogs, PR reviews, and audit trails easier to scan—especially useful in security and IaC repositories.

`<type>[optional scope][optional !]: <description>`

- `type`: Category of change (required).
- `scope`: Area of the codebase affected, e.g., `(ci)`, `(terraform)`, `(policy)`, `(sentinel)` (optional).
- `!`: Indicates a breaking change (optional).
- `description`: Short imperative summary in lowercase/present tense, no trailing period (required).

## Common Types

| Type | When to Use | Example |
| :--- | :--- | :--- |
| `feat` | New feature, module, control, or workflow | `feat(network): add hub-and-spoke VNet module` |
| `fix` | Bug fix (non-security) | `fix(dns): resolve private endpoint link name` |
| `secfix` / `fix` | Security hardening or vulnerability remediation | `fix(storage): disable public network access` |
| `chore` | Repo setup, tooling, maintenance, ignore rules | `chore: initialize repo skeleton and dependabot` |
| `ci` | GitHub Actions workflow changes | `ci(checkov): enforce fail-closed PR scanning` |
| `docs` | Documentation, diagrams, threat models, walkthroughs | `docs(stride): add initial threat model` |
| `refactor` | Code restructuring without changing behavior | `refactor(iam): extract RBAC role assignments` |
| `test` | Validation tests, policy/rule test fixtures | `test(policy): add storage public access denial case` |

# Technologies

| Technologies | Definition | Provider | Open-Source |
| :--- | :--- | :--- | :--- |
| `Terraform` | Infrastructure-as-Code that use configuration files (.tf) to declare, version, review and provision cloud resources | IBM (HashiCorp) | No |
| `Checkov` | Static-analysis security scanner for IaC | Palo Alto Networks (Bridgecrew) | Yes |
| `Dependabot` | Automated code scanner for secrets and dependencies detection | GitHub | Yes |

# Notions
| Technologies | Definition |
| :--- | :--- |
| `Manifest` | Configuration file that declare what dependencies the project wants |
| `Pin` | Explicit version constraint that lock a dependency to a specify version |
| `Lockfile` | Record of the exact versions that are resolved and installed on a machine |