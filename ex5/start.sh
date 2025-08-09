terraform init
terraform apply -auto-approve

# Verificare continut (JSON) prin CLI
awslocal secretsmanager get-secret-value --secret-id db-credentials   --query SecretString --output text | jq .