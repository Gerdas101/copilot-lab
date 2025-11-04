// Creates a resource group in the specified location.
// Parameters allow for easy reuse and automation.

targetScope = 'subscription'

@description('The name of the resource group to be created.')
param resourceGroupName string = 'copilot-lab-rg-gj'

@description('The location for the resource group.')
param location string = 'East US'

resource resourceGroup 'Microsoft.Resources/resourceGroups@2021-04-01' = {
  name: resourceGroupName
  location: location
}

output resourceGroupName string = resourceGroup.name

// This template is designed for secure, repeatable deployments.
// No credentials are stored; all configuration is parameterized.