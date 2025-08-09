# se creaza un bucket S3 nou cu numele mport-me
awslocal s3 mb s3://import-me
awslocal s3 cp /etc/hosts s3://import-me/hosts.txt


terraform init

terraform import aws_s3_bucket.imported import-me

# La apply va rula si listarea bucket-ului
terraform apply -auto-approve
