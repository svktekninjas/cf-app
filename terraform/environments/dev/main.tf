terraform {
  required_providers {
    kubernetes = {
      source  = "hashicorp/kubernetes"
      version = "~> 2.0"
    }
    helm = {
      source  = "hashicorp/helm"
      version = "~> 2.0"
    }
  }
}

provider "kubernetes" {
  host                   = var.cluster_endpoint
  token                  = "sha256~yF7OQ1m6Q4y3TnIhUrDBgg5gnIriq1XzaMn-aGsQuys"
  insecure               = var.cluster_insecure
}

provider "helm" {
  kubernetes {
    host                   = var.cluster_endpoint
    token                  = "sha256~yF7OQ1m6Q4y3TnIhUrDBgg5gnIriq1XzaMn-aGsQuys"
    insecure               = var.cluster_insecure
  }
}

# module "iam" {
#   source = "../../modules/iam"
#   
#   oidc_provider_arn = var.oidc_provider_arn
#   oidc_provider_url = var.oidc_provider_url
# }

module "microservices" {
  source = "../../modules/microservices"
  
  namespace             = var.namespace
  namespace_labels      = var.namespace_labels
  services              = var.services
  ecr_registry          = var.ecr_registry
  ecr_repository_prefix = var.ecr_repository_prefix
  image_tag             = var.image_tag
  image_pull_policy     = var.image_pull_policy
  helm_charts_path      = var.helm_charts_path
}