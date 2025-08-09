#!/bin/bash

terraform init
terraform apply -auto-approve

# verificare
awslocal s3 ls s3://tema-ex1-bucket
awslocal s3 cp s3://tema-ex1-bucket/salut.txt -