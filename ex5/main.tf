locals {
  secret_payload = jsonencode({
    db_username = var.db_username
    db_password = var.db_password
  })
}

resource "aws_secretsmanager_secret" "db" {
  name = "db-credentials"
}

resource "aws_secretsmanager_secret_version" "dbv" {
  secret_id     = aws_secretsmanager_secret.db.id
  secret_string = local.secret_payload
}

output "secret_arn" {
  value       = aws_secretsmanager_secret.db.arn
  description = "ARN-ul secretului creat"
}
