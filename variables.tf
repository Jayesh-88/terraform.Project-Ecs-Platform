variable "project_name" {}
variable "environment" {}
variable "aws_region" { default = "ap-south-1" }
variable "tags" { type = map(string) }

# ECR
variable "ecr_repository_name" {}

# ECS
variable "ecs_cluster_name" {}
variable "ecs_service_name" {}
variable "task_definition_family" {}
variable "cpu" {}
variable "memory" {}
variable "container_port" { default = 8080 }
variable "desired_count" {}

# Networking
variable "vpc_id" {}
variable "subnet_ids" { type = list(string) }
variable "security_group_ids" { type = list(string) }

# ALB
variable "alb_arn" {}
variable "certificate_arn" {}
variable "target_group_name" {}
variable "host_header" {}
variable "path_pattern" { default = "/*" }
variable "listener_rule_priority" {}

# Route53
variable "domain_name" {}
variable "record_name" {}

# CI/CD
variable "pipeline_name" {}
variable "github_owner" {}
variable "github_repo" {}
variable "github_branch" { default = "main" }
variable "github_oauth_token" { sensitive = true }
variable "manual_approval_email" {}

variable "secrets" {
  description = "Map of secrets to create and inject into ECS"
  type = map(object({
    description = string
    value       = string
  }))
  sensitive = true
}
variable "project_name" {
  description = "Project / application name"
  type        = string
}

variable "environment" {
  description = "Environment name (dev | qa | uat | prod)"
  type        = string
}

variable "tags" {
  description = "Common tags for all resources"
  type        = map(string)
  default     = {}
}
