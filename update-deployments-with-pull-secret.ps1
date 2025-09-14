# Update all deployments to use ECR pull secret
$deploymentFiles = Get-ChildItem -Path "deployments" -Filter "*.yaml" | Where-Object { $_.Name -ne "ecr-token-rotator.yaml" }

foreach ($file in $deploymentFiles) {
    $content = Get-Content $file.FullName -Raw
    
    # Add imagePullSecrets to deployment spec
    if ($content -match "spec:\s*\n\s*containers:") {
        $updatedContent = $content -replace "(spec:\s*\n)(\s*containers:)", "`$1      imagePullSecrets:`n      - name: ecr-registry-secret`n`$2"
        Set-Content -Path $file.FullName -Value $updatedContent
        Write-Host "Updated $($file.Name) with ECR pull secret"
    }
}

Write-Host "All deployment files updated successfully!"