# Root folder
$root = "dbx-Platform-engg"
New-Item -ItemType Directory -Path $root -Force

# Terraform structure
$terraform = Join-Path $root "terraform"
New-Item -ItemType Directory -Path $terraform -Force

# terraform/global
$global = Join-Path $terraform "global"
New-Item -ItemType Directory -Path $global -Force
New-Item -ItemType File -Path (Join-Path $global "providers.tf") -Force
New-Item -ItemType File -Path (Join-Path $global "backend.tf") -Force
New-Item -ItemType File -Path (Join-Path $global "variables.tf") -Force

# terraform/azure
$azure = Join-Path $terraform "azure"
New-Item -ItemType Directory -Path $azure -Force
New-Item -ItemType File -Path (Join-Path $azure "main.tf") -Force
New-Item -ItemType File -Path (Join-Path $azure "networking.tf") -Force
New-Item -ItemType File -Path (Join-Path $azure "databricks_workspace.tf") -Force
New-Item -ItemType File -Path (Join-Path $azure "outputs.tf") -Force

# terraform/account
$account = Join-Path $terraform "account"
New-Item -ItemType Directory -Path $account -Force
New-Item -ItemType File -Path (Join-Path $account "identities.tf") -Force
New-Item -ItemType File -Path (Join-Path $account "metastore.tf") -Force
New-Item -ItemType File -Path (Join-Path $account "workspace_assignment.tf") -Force

# terraform/workspace
$workspace = Join-Path $terraform "workspace"
New-Item -ItemType Directory -Path $workspace -Force
New-Item -ItemType File -Path (Join-Path $workspace "permissions.tf") -Force

# terraform/environments
$env = Join-Path $terraform "environments"
New-Item -ItemType Directory -Path $env -Force
New-Item -ItemType File -Path (Join-Path $env "dev.tfvars") -Force
New-Item -ItemType File -Path (Join-Path $env "test.tfvars") -Force
New-Item -ItemType File -Path (Join-Path $env "prod.tfvars") -Force

# dabs root
$dabs = Join-Path $root "dabs"
New-Item -ItemType Directory -Path $dabs -Force
New-Item -ItemType File -Path (Join-Path $dabs "databricks.yml") -Force

# dabs/resources
$dabsResources = Join-Path $dabs "resources"
New-Item -ItemType Directory -Path $dabsResources -Force
New-Item -ItemType File -Path (Join-Path $dabsResources "clusters.yaml") -Force
New-Item -ItemType File -Path (Join-Path $dabsResources "jobs.yaml") -Force
New-Item -ItemType File -Path (Join-Path $dabsResources "pipelines.yaml") -Force
New-Item -ItemType File -Path (Join-Path $dabsResources "permissions.yaml") -Force

# dabs/resources/notebooks
$notebooks = Join-Path $dabsResources "notebooks"
New-Item -ItemType Directory -Path $notebooks -Force

# dabs/scripts
$dabsScripts = Join-Path $dabs "scripts"
New-Item -ItemType Directory -Path $dabsScripts -Force
New-Item -ItemType File -Path (Join-Path $dabsScripts "bootstrap.sh") -Force

# dabs/environments
$dabsEnv = Join-Path $dabs "environments"
New-Item -ItemType Directory -Path $dabsEnv -Force

# dabs/environments/dev
$dabsDev = Join-Path $dabsEnv "dev"
New-Item -ItemType Directory -Path $dabsDev -Force
New-Item -ItemType File -Path (Join-Path $dabsDev "variables.yaml") -Force

# dabs/environments/test
$dabsTest = Join-Path $dabsEnv "test"
New-Item -ItemType Directory -Path $dabsTest -Force
New-Item -ItemType File -Path (Join-Path $dabsTest "variables.yaml") -Force

# dabs/environments/prod
$dabsProd = Join-Path $dabsEnv "prod"
New-Item -ItemType Directory -Path $dabsProd -Force
New-Item -ItemType File -Path (Join-Path $dabsProd "variables.yaml") -Force

# .github/workflows
$github = Join-Path $root ".github"
New-Item -ItemType Directory -Path $github -Force

$workflows = Join-Path $github "workflows"
New-Item -ItemType Directory -Path $workflows -Force
New-Item -ItemType File -Path (Join-Path $workflows "terraform-deploy.yml") -Force
New-Item -ItemType File -Path (Join-Path $workflows "dabs-deploy.yml") -Force

Write-Host "Folder structure created successfully!"