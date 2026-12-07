new-azresourceGroup -Name "ContosoResourceGroup" -Location 'eastus2'

$RGName = "ContosoResourceGroup"

New-AzResourceGroupDeployment -ResourceGroupName $RGName -TemplateFile azuredeploy.json -TemplateParameterFile azuredeploy.parameters.json