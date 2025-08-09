resource "aws_dynamodb_table" "t" {
  name           = var.table_name
  billing_mode   = "PAY_PER_REQUEST"
  hash_key       = "product_id"

  attribute {
    name = "product_id"
    type = "S"
  }
}

resource "aws_dynamodb_table_item" "item1" {
  table_name = aws_dynamodb_table.t.name
  hash_key   = aws_dynamodb_table.t.hash_key

  item = jsonencode({
    product_id = { S = "prod-1" }
    name       = { S = "Laptop" }
    price      = { N = "1299" }
  })
}

output "table" { value = aws_dynamodb_table.t.name }