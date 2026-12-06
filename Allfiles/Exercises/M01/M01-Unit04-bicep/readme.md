This bicep template creates three VNets, and their associated subnets.

1. Create a resource group using Az PowerShell

```
new-azresourceGroup -Name "ContosoResourceGroup" -Location 'eastus2'
```

The provided parameters deploy `CoreServicesVnet` to `location01` (`eastus2`), `ManufacturingVnet` to `location02` (`westus3`), and `ResearchVnet` to `location03` (`southcentralus`). The Bicep defaults use `westus2` for `location02`; the parameter file overrides that value. Make sure the selected regions are allowed for your subscription. If Azure reports a location policy violation, change that region's value in `azuredeploy.parameters.json`.

2. Deploy the bicep template along with the parameters file using the command below:

```
$date = Get-Date -Format "MM-dd-yyyy"
$deploymentName = "AzInsiderDeployment"+"$date"

New-AzResourceGroupDeployment -Name $deploymentName -ResourceGroupName ContosoResourceGroup -TemplateFile .\main.bicep -TemplateParameterFile .\azuredeploy.parameters.json -c
```