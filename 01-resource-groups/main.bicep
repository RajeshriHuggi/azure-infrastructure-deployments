targetScope = 'subscription'
param location string = 'centralindia'
param resourceGroupName string = 'rg-infra-lab'
resource rg 'Microsoft.Resources/resourceGroups@2022-09-01' = {
  name: resourceGroupName
  location: location
  tags: {
    environment: 'lab'
  }
}
