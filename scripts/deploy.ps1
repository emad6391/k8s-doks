Write-Host "================================="
Write-Host "Deploying infrastructure"
Write-Host "================================="

Set-Location ../terraform/infra/envs/dev

terraform init
terraform apply -auto-approve

if ($LASTEXITCODE -ne 0) {
    throw "Infrastructure deployment failed"
}

Write-Host "================================="
Write-Host "Fetching cluster name"
Write-Host "================================="

$CLUSTER_NAME = terraform output -raw cluster_name

Write-Host "Cluster: $CLUSTER_NAME"

Write-Host "================================="
Write-Host "Generating kubeconfig"
Write-Host "================================="

doctl kubernetes cluster kubeconfig save $CLUSTER_NAME

if ($LASTEXITCODE -ne 0) {
    throw "Failed to generate kubeconfig"
}

Write-Host "================================="
Write-Host "Waiting for Kubernetes nodes"
Write-Host "================================="

do {
    Start-Sleep -Seconds 15
    kubectl get nodes
} while ($LASTEXITCODE -ne 0)

Write-Host "================================="
Write-Host "Deploying Kubernetes bootstrap"
Write-Host "================================="

Set-Location ../../../kubernetes-bootstrap/envs/dev

terraform init
terraform apply -auto-approve

if ($LASTEXITCODE -ne 0) {
    throw "Kubernetes bootstrap failed"
}

Write-Host "================================="
Write-Host "Deployment completed"
Write-Host "================================="