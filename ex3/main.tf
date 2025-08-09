resource "aws_s3_bucket" "imported" {
  bucket = "import-me"
}

# "Pas de listare" a conținutului bucket-ului importat:
resource "null_resource" "list_bucket" {
  triggers = {
    bucket = aws_s3_bucket.imported.bucket
  }

  provisioner "local-exec" {
    command = "awslocal s3 ls s3://${self.triggers.bucket} || true"
  }
}
