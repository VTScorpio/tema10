resource "aws_s3_bucket" "b" {
  bucket = var.bucket_name
}

resource "aws_s3_object" "salut" {
  bucket = aws_s3_bucket.b.id
  key    = "salut.txt"
  source = "${path.module}/files/salut.txt"
  etag   = filemd5("${path.module}/files/salut.txt")
}

resource "aws_s3_object" "config" {
  bucket = aws_s3_bucket.b.id
  key    = "config.json"
  source = "${path.module}/files/config.json"
  etag   = filemd5("${path.module}/files/config.json")
}

output "bucket" { value = aws_s3_bucket.b.bucket }
