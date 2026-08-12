// RECONSTRUCTED — not verbatim recovered. Built from a property checklist plus confirmed live behavior
// (name, notScopes logic, excludeSandbox default). Resource/variable names below are my best guess, not
// confirmed. Diff this against your real file before treating it as source of truth.

targetScope = 'subscription'

param definitionId string
param excludeSandbox bool = false

var sandboxRgScope = '${subscription().id}/resourceGroups/sandbox-rg'

// apiVersion NOT recovered from chat history. 2026-06-01 below is the current stable version per
// Microsoft Learn (checked 2026-08-11) — plausible but unconfirmed as what you actually deployed.
// Confirm with:
// az provider show --namespace Microsoft.Authorization --query "resourceTypes[?resourceType=='policyAssignments'].apiVersions[0]" -o tsv
resource tagPolicyAssignment 'Microsoft.Authorization/policyAssignments@2026-06-01' = {
  name: 'pa-prj2-test-01'
  properties: {
    policyDefinitionId: definitionId
    notScopes: excludeSandbox ? [sandboxRgScope] : []
  }
}

output assignmentId string = tagPolicyAssignment.id
