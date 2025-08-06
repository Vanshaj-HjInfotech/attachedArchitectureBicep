param webAppName string
param location string
param appServicePlanId string
param subnetResourceId string

resource webApp 'Microsoft.Web/sites@2022-03-01' = {
  name: webAppName
  location: location
  properties: {
    serverFarmId: appServicePlanId
    siteConfig: {
      virtualNetworkSubnetId: subnetResourceId
    }
    httpsOnly: true
  }
}
