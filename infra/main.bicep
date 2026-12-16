@description('Azure region for all resources')
param location string = resourceGroup().location

@description('Short prefix for the storage account name (lowercase letters and numbers only)')
param storagePrefix string = 'stweb'

var uniqueSuffix = take(uniqueString(resourceGroup().id, storagePrefix), 10)
var storageAccountName = toLower('${storagePrefix}${uniqueSuffix}')

resource storageAccount 'Microsoft.Storage/storageAccounts@2023-05-01' = {
  name: storageAccountName
  location: location
  sku: {
    name: 'Standard_LRS'
  }
  kind: 'StorageV2'
  properties: {
    accessTier: 'Hot'
    minimumTlsVersion: 'TLS1_2'
    allowBlobPublicAccess: true
  }
}

output storageAccountName string = storageAccount.name
output primaryWebEndpoint string = storageAccount.properties.primaryEndpoints.web
