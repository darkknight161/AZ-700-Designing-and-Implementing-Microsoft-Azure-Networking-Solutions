This bicep template creates three VNets, and their associated subnets.

1. Create a resource group using Az PowerShell

```
new-azresourceGroup -Name "ContosoResourceGroup" -Location 'eastus'
```

The template deploys `CoreServicesVnet` to `location01` (`eastus`), `ManufacturingVnet` to `location02` (`westeurope`), and `ResearchVnet` to `location03` (`southeastasia`). Before deploying, make sure these regions are allowed for your subscription. If Azure reports a location policy violation, change that region's value in `azuredeploy.parameters.json` to a region allowed by your subscription. In particular, the `ManufacturingVnet` error means `location02` is being rejected.

2. Deploy the bicep template along with the parameters file using the command below:

```
$date = Get-Date -Format "MM-dd-yyyy"
$deploymentName = "AzInsiderDeployment"+"$date"

New-AzResourceGroupDeployment -Name $deploymentName -ResourceGroupName ContosoResourceGroup -TemplateFile .\main.bicep -TemplateParameterFile .\azuredeploy.parameters.json -c
```