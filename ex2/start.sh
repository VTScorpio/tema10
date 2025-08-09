terraform init
terraform apply -auto-approve

awslocal dynamodb list-tables
awslocal dynamodb get-item \
  --table-name tema-products \
  --key '{"product_id":{"S":"prod-1"}}'
