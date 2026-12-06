variable "aws_region" {
  type    = string
  default = "us-east-2"
}

variable "project_name" {
  type    = string
  default = "2048-game-build"
}

variable "ecr_repository_name" {
  type    = string
  default = "2048-game-repo"
}

variable "github_repo_url" {
  type = string
}

variable "branch_name" {
  type    = string
  default = "main"
}
variable "github_connection_arn" {
  description = "AWS CodeConnections ARN for GitHub"
  type        = string
}
variable "github_repository" {
  description = "GitHub repository in owner/repository format"
  type        = string
}

variable "github_branch" {
  description = "GitHub source branch"
  type        = string
  default     = "main"
}

variable "ecs_cluster_name" {
  description = "Existing ECS cluster name"
  type        = string
}

variable "ecs_service_name" {
  description = "Existing ECS service name"
  type        = string
}


