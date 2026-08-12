# Azure Cost Governance Policy

A subscription-scoped custom Azure Policy, deployed via Bicep, that enforces a `CostCenter` tag on resource group creation with a configurable Deny/Audit effect. Verified end-to-end via Azure CLI.

## Architecture

```
main.bicep                          # subscription-scope deployment, wires the modules
modules/
  policy-definition.bicep           # custom policy: requires CostCenter tag on resource groups
  policy-assignment.bicep           # assigns the definition at subscription scope
```

## Verified Behavior

- `az group create` **without** a `CostCenter` tag -> blocked (`RequestDisallowedByPolicy`)
- `az group create` **with** a `CostCenter` tag -> succeeds

## Blast Radius Incident (Resolved)

During testing, `excludeSandbox` was left `false`, so `notScopes` stayed empty and the Deny effect applied to the entire subscription -- no exceptions. The assignment (`pa-prj2-test-01`) blocked resource-group creation across other portfolio projects until it was removed.

**Resolution:**
```bash
az policy assignment delete --name pa-prj2-test-01
```
Verified via `az policy assignment list` returning no assignments.

## Exam Traps Demonstrated

| # | Trap |
|---|---|
| 1 | `deny` blocks new or updated resources; `audit` only flags non-compliant resources in the Compliance blade -- neither acts retroactively on resources that already exist |
| 2 | Assignment scope is inherited down the hierarchy (subscription -> every resource group below it) unless explicitly excluded via `notScopes` |
| 3 | A subscription-scoped Deny assignment with an empty `notScopes` has subscription-wide blast radius -- it blocks unrelated projects, not just the one under test |

## Screenshots

*Screenshot pairs (tag missing -> blocked, tag present -> succeeds) to be added.*
