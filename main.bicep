// ----- PARAMETERS -----
param location string = resourceGroup().location
param storageAccountLocation string = 'canadacentral' // not all resources fit in the same location in my subscription

param appServiceAppName string = 'toylaunch${uniqueString(resourceGroup().id)}'
param storageAccountName string = 'toylaunch${uniqueString(resourceGroup().id)}' // uniqueString() produces a 13 characters string from a seed

@allowed([
    'prod'
    'dev'
])
param environmentType string

// ----- VARIABLES -----
var appServicePlanName = 'toy-product-launch-plan'
var storageAccountSkuName = (environmentType == 'prod') ? 'Standard_GRS' : 'Standard_LRS'
var appServicePlanSkuName = (environmentType == 'prod') ? 'P2v3' : 'F1'

// ----- RESOURCES -----
// From my understanding, this is like a semi-ordered database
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

resource appServicePlan 'Microsoft.Web/serverfarms@2025-03-01' = {
    name: appServicePlanName
    location: location
    sku: {
        name: appServicePlanSkuName
    }
}

// The appServiceApp lives inside the appServicePlan
resource appServiceApp 'Microsoft.Web/sites@2025-03-01' = {
    name: appServiceAppName
    location: location
    properties: {
        serverFarmId: appServicePlan.id
        httpsOnly: true
    }
}
