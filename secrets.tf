variable "dockerhub_username" {
  type = string
}

variable "dockerhub_token" {
  type      = string
  sensitive = true
  ephemeral = true
}

resource "aws_secretsmanager_secret" "dockerhub" {
  name = "devsecops/dockerhub"
}

resource "aws_secretsmanager_secret_version" "dockerhub" {
  secret_id = aws_secretsmanager_secret.dockerhub.id

  secret_string_wo = jsonencode({
    username = var.dockerhub_username
    token    = var.dockerhub_token
  })

  secret_string_wo_version = 1
}
