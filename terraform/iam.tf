
# Retrieve the existing ECR repository
data "aws_ecr_repository" "game" {
  name = var.ecr_repository_name
}

# Create IAM service role for AWS CodeBuild
resource "aws_iam_role" "codebuild_role" {
  name = "2048-codebuild-role"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "codebuild.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })
}

# Attach permissions to the CodeBuild IAM role
resource "aws_iam_role_policy" "codebuild_policy" {
  name = "2048-codebuild-policy"
  role = aws_iam_role.codebuild_role.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      # CloudWatch logging permissions
      {
        Sid    = "CloudWatchLogs"
        Effect = "Allow"

        Action = [
          "logs:CreateLogGroup",
          "logs:CreateLogStream",
          "logs:PutLogEvents"
        ]

        Resource = "*"
      },

      # ECR authentication permissions
      {
        Sid      = "ECRAuthentication"
        Effect   = "Allow"
        Action   = "ecr:GetAuthorizationToken"
        Resource = "*"
      },

      # ECR Docker image push and pull permissions
      {
        Sid    = "ECRImageAccess"
        Effect = "Allow"

        Action = [
          "ecr:BatchCheckLayerAvailability",
          "ecr:GetDownloadUrlForLayer",
          "ecr:BatchGetImage",
          "ecr:InitiateLayerUpload",
          "ecr:UploadLayerPart",
          "ecr:CompleteLayerUpload",
          "ecr:PutImage"
        ]

        Resource = data.aws_ecr_repository.game.arn
      }
    ]
  })
}
# Allow CodeBuild to access GitHub through CodeConnections

resource "aws_iam_role_policy" "github_connection_policy" {
  name = "2048-github-connection-policy"
  role = aws_iam_role.codebuild_role.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "codeconnections:GetConnection",
          "codeconnections:GetConnectionToken"
        ]

        Resource = var.github_connection_arn
      }
    ]
  })
}