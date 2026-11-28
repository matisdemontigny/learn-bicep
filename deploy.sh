resourceGroupName='learn-bicep'


(az group list | grep "$resourceGroupName" > /dev/null || az group create -n "$resourceGroupName" -l eastus ) && \
az deployment group create \
-g "$resourceGroupName" \
-n main \
-f main.bicep \
-p environmentType=dev \