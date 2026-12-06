resource "aws_codeconnections_connection" "github" {
  name          = "2048-github-connection"
  provider_type = "GitHub"
}