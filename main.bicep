targetScope = 'subscription'

module policyDefModule 'modules/policy-definition.bicep' = {
  name: 'deploy-tag-policy-definition'
}

module policyAssignModule 'modules/policy-assignment.bicep' = {
  name: 'deploy-tag-policy-assignment'
  params: {
    definitionId: policyDefModule.outputs.definitionId
    // false matches the currently deployed assignment (notScopes: [], subscription-wide, no exclusions).
    // Wiring of this param through main.bicep is RECONSTRUCTED, not recovered verbatim — check against your copy.
    excludeSandbox: false
  }
}
