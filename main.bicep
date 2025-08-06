targetScope = 'subscription'

param location string = 'eastus'

// 1. Resource Group
module rg 'modules/resourceGroup.bicep' = {
  name: 'create-rg'
  params: {
    rgName: 'dev-env-rg'
    location: location
  }
}

// 2. Virtual Network
module vnet 'modules/virtualNetwork.bicep' = {
  name: 'create-vnet'
  scope: resourceGroup(rg.outputs.rgName)
  params: {
    vnetName: 'dev-vnet'
    location: location
  }
}

// 3. App Service Plan
module plan 'modules/appServicePlan.bicep' = {
  name: 'create-app-plan'
  scope: resourceGroup(rg.outputs.rgName)
  params: {
    planName: 'dev-app-plan'
    location: location
  }
}

// 4. Web App
module webapp 'modules/webApp.bicep' = {
  name: 'create-webapp'
  scope: resourceGroup(rg.outputs.rgName)
  params: {
    webAppName: 'dev-web-app123' // must be globally unique
    location: location
    appServicePlanId: plan.outputs.planId
    subnetResourceId: vnet.outputs.webSubnetId
  }
}

// 5. SQL Database
module sql 'modules/sqlDatabase.bicep' = {
  name: 'create-sql-db'
  scope: resourceGroup(rg.outputs.rgName)
  params: {
    sqlServerName: 'devsqlserver123456' // must be globally unique
    databaseName: 'devdatabase'
    adminUsername: 'sqladminuser'
    adminPassword: 'P@ssw0rd1234'
    location: location
    subnetResourceId: vnet.outputs.dbSubnetId
  }
}
