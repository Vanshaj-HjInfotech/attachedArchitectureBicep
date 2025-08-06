param vnetName string
param location string

resource vnet 'Microsoft.Network/virtualNetworks@2022-07-01' = {
  name: vnetName
  location: location
  properties: {
    addressSpace: {
      addressPrefixes: [
        '10.0.0.0/16'
      ]
    }
    subnets: [
      {
        name: 'web-subnet'
        properties: {
          addressPrefix: '10.0.1.0/24'
        }
      }
      {
        name: 'db-subnet'
        properties: {
          addressPrefix: '10.0.2.0/24'
        }
      }
    ]
  }
}

output webSubnetId string = resourceId('Microsoft.Network/virtualNetworks/subnets', vnet.name, 'web-subnet')
output dbSubnetId string = resourceId('Microsoft.Network/virtualNetworks/subnets', vnet.name, 'db-subnet')
