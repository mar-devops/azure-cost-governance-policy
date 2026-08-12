targetScope = 'subscription'

param tagName string = 'CostCenter'
param policyEffect string = 'deny'

// KNOWN OPEN ISSUE (flagged before, not confirmed resolved):
// this apiVersion is a preview version. For a portfolio piece, check for a stable GA version:
// az provider show --namespace Microsoft.Authorization --query "resourceTypes[?resourceType=='policyDefinitions'].apiVersions[0]" -o tsv
resource tagPolicy 'Microsoft.Authorization/policyDefinitions@2026-01-01-preview' = {
  name: 'require-costcenter-tag-on-rg'
  properties: {
    policyType: 'Custom'
    mode: 'All'
    parameters: {
      tagName: {
        type: 'String'
        metadata: {
          displayName: 'Tag Name'
          description: 'Name of the tag to require on resource groups'
        }
        defaultValue: 'CostCenter'
      }
    }
    policyRule: {
      if: {
        allOf: [
          {
            equals: 'Microsoft.Resources/subscriptions/resourceGroups'
            field: 'type'
          }
          {
            exists: 'false'
            field: '''[concat('tags[', parameters('tagName'), ']')]'''
          }
        ]
      }
      then: {
        effect: policyEffect
      }
    }
  }
}

output definitionId string = tagPolicy.id
