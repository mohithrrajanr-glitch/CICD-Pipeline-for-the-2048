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

output "codepipeline_name" {
  value = aws_codepipeline.game.name
}

output "github_connection_arn" {
  value = aws_codeconnections_connection.github.arn
}

output "pipeline_artifact_bucket" {
  value = aws_s3_bucket.pipeline_artifacts.bucket
}
