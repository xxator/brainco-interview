#!/bin/bash
# Initialize LocalStack resources
# Add your AWS resource creation commands here as needed

ENDPOINT="http://localhost:4566"
REGION="us-east-1"

awslocal() {
  aws --endpoint-url="$ENDPOINT" --region="$REGION" "$@"
}

echo "=== LocalStack Resource Initialization ==="

# Example: Create an S3 bucket
# awslocal s3 mb s3://my-bucket

# Example: Create a DynamoDB table
# awslocal dynamodb create-table \
#   --table-name my-table \
#   --attribute-definitions AttributeName=id,AttributeType=S \
#   --key-schema AttributeName=id,KeyType=HASH \
#   --billing-mode PAY_PER_REQUEST

# Example: Create an SQS queue
# awslocal sqs create-queue --queue-name my-queue

# Example: Create an SNS topic
# awslocal sns create-topic --name my-topic

echo "=== Initialization complete ==="
