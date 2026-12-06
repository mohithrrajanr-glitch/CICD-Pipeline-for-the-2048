data "aws_caller_identity" "current" {}
data "aws_iam_role" "ecs_execution" {
  name = "ecsTaskExecutionRole"
}
