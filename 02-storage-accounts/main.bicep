targetScope = 'subscription'
param location string = 'centralindia'
param resourceGroupName string = 'rg-storage-lab'
param storageAccountName string
resource rg 'Microsoft.Resources/resourceGroups@2022-09-01' = {
  name: resourceGroupName
  location: location
}
module storage 'storage.bicep' = {
  name: 'storage-lab'
  scope: rg
  params: {
    location: location
    storageAccountName: storageAccountName
  }
}
