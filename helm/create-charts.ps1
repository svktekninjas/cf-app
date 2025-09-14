$services = @(
    @{name="api-gateway-service"; port=8080; image="api-gateway-service"},
    @{name="frontend"; port=80; image="frontend"},
    @{name="bench-profiles-service"; port=8080; image="bench-profiles-service"},
    @{name="common-excel-service"; port=8080; image="common-excel-service"},
    @{name="daily-submissions-service"; port=8080; image="daily-submissions-service"},
    @{name="interviews-service"; port=8080; image="interviews-service"},
    @{name="naming-server-service"; port=8080; image="naming-server-service"},
    @{name="placements-service"; port=8080; image="placements-service"},
    @{name="spring-boot-admin"; port=8080; image="spring-boot-admin"}
)

foreach ($service in $services) {
    $serviceName = $service.name
    $port = $service.port
    $image = $service.image
    
    # Create templates directory
    New-Item -ItemType Directory -Path "$serviceName\templates" -Force
    
    # Create Chart.yaml
    @"
apiVersion: v2
name: $serviceName
description: A Helm chart for $serviceName
type: application
version: 0.1.0
appVersion: "latest"
"@ | Out-File -FilePath "$serviceName\Chart.yaml" -Encoding UTF8
    
    # Create values.yaml
    @"
replicaCount: 1

image:
  repository: 818140567777.dkr.ecr.us-east-1.amazonaws.com/consultingfirm/$image
  tag: "latest"
  pullPolicy: IfNotPresent

nameOverride: ""
fullnameOverride: ""

service:
  type: ClusterIP
  port: $port
  targetPort: $port

route:
  enabled: true
  host: ""

resources: {}

nodeSelector: {}

tolerations: []

affinity: {}
"@ | Out-File -FilePath "$serviceName\values.yaml" -Encoding UTF8
}