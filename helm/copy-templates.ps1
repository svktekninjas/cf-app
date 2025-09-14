$services = @("api-gateway-service", "frontend", "bench-profiles-service", "common-excel-service", "daily-submissions-service", "interviews-service", "naming-server-service", "placements-service", "spring-boot-admin")

foreach ($service in $services) {
    # Copy template files from spring-cloud-config to each service
    Copy-Item "spring-cloud-config\templates\deployment.yaml" "$service\templates\deployment.yaml"
    Copy-Item "spring-cloud-config\templates\service.yaml" "$service\templates\service.yaml"
    Copy-Item "spring-cloud-config\templates\route.yaml" "$service\templates\route.yaml"
    
    # Create service-specific _helpers.tpl
    $helpersContent = Get-Content "spring-cloud-config\templates\_helpers.tpl" -Raw
    $helpersContent = $helpersContent -replace "spring-cloud-config", $service
    $helpersContent | Out-File -FilePath "$service\templates\_helpers.tpl" -Encoding UTF8
    
    # Update deployment.yaml with service-specific names
    $deploymentContent = Get-Content "$service\templates\deployment.yaml" -Raw
    $deploymentContent = $deploymentContent -replace "spring-cloud-config", $service
    $deploymentContent | Out-File -FilePath "$service\templates\deployment.yaml" -Encoding UTF8
    
    # Update service.yaml with service-specific names
    $serviceContent = Get-Content "$service\templates\service.yaml" -Raw
    $serviceContent = $serviceContent -replace "spring-cloud-config", $service
    $serviceContent | Out-File -FilePath "$service\templates\service.yaml" -Encoding UTF8
    
    # Update route.yaml with service-specific names
    $routeContent = Get-Content "$service\templates\route.yaml" -Raw
    $routeContent = $routeContent -replace "spring-cloud-config", $service
    $routeContent | Out-File -FilePath "$service\templates\route.yaml" -Encoding UTF8
    
    Write-Host "Created Helm chart for $service"
}