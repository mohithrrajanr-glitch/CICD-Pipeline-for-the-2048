output "codebuild_project_name" {
  value = aws_codebuild_project.game.name
}

output "codebuild_project_arn" {
  value = aws_codebuild_project.game.arn
}

output "ecr_repository_uri" {
  value = data.aws_ecr_repository.game.repository_url
}

output "codebuild_role_arn" {
  value = aws_iam_role.codebuild_role.arn
}
