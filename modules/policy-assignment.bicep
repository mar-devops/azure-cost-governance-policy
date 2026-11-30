targetScope = 'subscription'

@description('Resource ID of the policy definition to assign.')
param definitionId string

@description('If true, sandbox-rg is excluded from the assignment via notScopes.')
param excludeSandbox bool = false

var sandboxRgScope = '${subscription().id}/resourceGroups/sandbox-rg'

resource tagPolicyAssignment 'Microsoft.Authorization/policyAssignments@2023-04-01' = {
  name: 'pa-prj2-test-01'
  properties: {
    displayName: 'Require CostCenter tag on resource groups'
    policyDefinitionId: definitionId
    notScopes: excludeSandbox ? [sandboxRgScope] : []
    nonComplianceMessages: [
      {
        message: 'Resource groups must have a CostCenter tag.'
      }
    ]
  }
}

output assignmentId string = tagPolicyAssignment.id
