#!/bin/bash


OUTPUT_DIR="/home/ubuntu/devops-shell-practice/reports"
TIMESTAMP=$(date +"%F_%H-%M-%S")
OUTPUT_FILE="$OUTPUT_DIR/aws_report_${TIMESTAMP}.txt"
mkdir -p "$OUTPUT_DIR"

echo "===== AWS Resource Report =====" > "$OUTPUT_FILE"
echo "Generated at: $(date)" >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"

# EC2 Instances
echo "---- EC2 Instances ----" >> "$OUTPUT_FILE"
aws ec2 describe-instances \
    --query 'Reservations[].Instances[].InstanceId' \
    --output text >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"

# S3 Buckets
echo "---- S3 Buckets ----" >> "$OUTPUT_FILE"
aws s3 ls >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"

# Lambda Functions (Fixed the typo from 'lamda' to 'lambda')
echo "---- Lambda Functions ----" >> "$OUTPUT_FILE"
aws lambda list-functions \
    --query 'Functions[].FunctionName' \
    --output text >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"

# IAM Users
echo "---- IAM Users ----" >> "$OUTPUT_FILE"
aws iam list-users \
    --query 'Users[].UserName' \
    --output text >> "$OUTPUT_FILE"

echo "" >> "$OUTPUT_FILE"

echo "===== END OF REPORT =====" >> "$OUTPUT_FILE"

# Print a nice success message to your screen
echo "Report successfully generated at: $OUTPUT_FILE"

# Auto-clean old reports more than 7 days old
find /home/ubuntu/devops-shell-practice/reports/ -name "aws_report_*.txt" -type f -mtime +7 -delete 
