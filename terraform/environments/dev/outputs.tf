output "namespace" {
  description = "CF microservices namespace"
  value       = module.microservices.namespace
}

output "deployed_services" {
  description = "List of deployed microservices"
  value       = module.microservices.deployed_services
}