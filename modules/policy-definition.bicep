targetScope = 'subscription'

@description('Tag that every resource group must carry.')
param tagName string = 'CostCenter'

@description('deny blocks non-compliant resource groups, audit only reports them.')
@allowed([
  'deny'
  'audit'
])
param policyEffect string = 'deny'

resource tagPolicy 'Microsoft.Authorization/policyDefinitions@2023-04-01' = {
  name: 'require-costcenter-tag-on-rg'
  properties: {
    displayName: 'Require ${tagName} tag on resource groups'
    policyType: 'Custom'
    mode: 'All'
    parameters: {
      tagName: {
        type: 'String'
        metadata: {
          displayName: 'Tag Name'
          description: 'Name of the tag to require on resource groups'
        }
        defaultValue: tagName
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
