param location string = resourceGroup().location
param storageAccountLocation string = 'canadacentral' // not all resources fit in the same location in my subscription

@minLength(2)
@maxLength(60)
param appServiceAppName string = 'toylaunch${uniqueString(resourceGroup().id)}'

@minLength(3)
@maxLength(24)
param storageAccountName string = 'toylaunch${uniqueString(resourceGroup().id)}' // uniqueString() produces a 13 characters string from a seed

@allowed([
    'prod'
    'dev'
])
param environmentType string

var storageAccountSkuName = (environmentType == 'prod') ? 'Standard_GRS' : 'Standard_LRS'

resource storageAccount 'Microsoft.Storage/storageAccounts@2026-09-01' = {
    name: storageAccountName
    location: storageAccountLocation
    sku: {
        name: storageAccountSkuName
    }
    kind: 'StorageV2'
    properties: {
        accessTier: 'Hot'
    }
}

module appService 'modules/appService.bicep' = {
  name: 'appService'
  params: {
    location: location
    appServiceAppName: appServiceAppName
    environmentType: environmentType
  }
}

output appServiceAppHostName string = appService.outputs.appServiceAppHostName
