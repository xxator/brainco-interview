# localstack/

LocalStack initialization scripts for local AWS service emulation.

## Files

| File | Purpose |
|------|---------|
| `init-aws.sh` | Creates AWS resources (S3 buckets, DynamoDB tables, SQS queues, SNS topics) on LocalStack startup |

## How It Works
- `just up` starts LocalStack and runs `init-aws.sh` automatically
- Script uses `aws` CLI with `--endpoint-url=http://localhost:4566`
- Helper function `awslocal()` wraps the endpoint flag

## Currently Initialized Resources
None yet — templates are commented out in `init-aws.sh`. Uncomment or add as needed.

## Adding Resources
1. Add `awslocal` commands to `init-aws.sh`
2. Run `just init` to apply (or `just reset` to start fresh)
3. Update this CLAUDE.md with the new resources
