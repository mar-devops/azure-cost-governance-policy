targetScope = 'subscription'

module policyDefModule 'modules/policy-definition.bicep' = {
  name: 'deploy-tag-policy-definition'
}

module policyAssignModule 'modules/policy-assignment.bicep' = {
  name: 'deploy-tag-policy-assignment'
  params: {
    definitionId: policyDefModule.outputs.definitionId
    // false = no exclusions: the Deny effect applies to the whole subscription
    // (see "Blast Radius Incident" in the README). Set to true to exclude sandbox-rg.
    excludeSandbox: false
  }
}
