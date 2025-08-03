#!/bin/bash

###############################################################################
# Author: Sujal Malhotra
# Version: v0.0.2
#
# Script to automate the process of listing all the resources in an AWS account.
#
# Supported AWS Services:
# 1. EC2
# 2. RDS
# 3. S3
# 4. CloudFront
# 5. VPC
# 6. IAM
# 7. Route53
# 8. CloudWatch
# 9. CloudFormation
# 10. Lambda
# 11. SNS
# 12. SQS
# 13. DynamoDB
# 14. EBS
#
# Usage: ./aws_resource_list.sh <aws_region> <aws_service>
# Example: ./aws_resource_list.sh us-east-1 ec2
###############################################################################

# Check if the required number of arguments are passed
if [ $# -ne 2 ]; then
    echo "Usage: ./aws_resource_list.sh <aws_region> <aws_service>"
    echo "Example: ./aws_resource_list.sh us-east-1 ec2"
    exit 1
fi

# Assign the arguments to variables and normalize service to lowercase
aws_region=$1
aws_service=$(echo "$2" | tr '[:upper:]' '[:lower:]')

# Check if AWS CLI is installed
if ! command -v aws &> /dev/null; then
    echo "AWS CLI is not installed. Please install it and try again."
    exit 1
fi

# Check if AWS CLI is configured
if [ ! -d ~/.aws ]; then
    echo "AWS CLI is not configured. Please run 'aws configure' and try again."
    exit 1
fi

# List AWS resources based on the selected service
case $aws_service in
    ec2)
        echo "Listing EC2 Instances in region: $aws_region"
        aws ec2 describe-instances --region "$aws_region"
        ;;
    rds)
        echo "Listing RDS Instances in region: $aws_region"
        aws rds describe-db-instances --region "$aws_region"
        ;;
    s3)
        echo "Listing S3 Buckets (global)"
        aws s3api list-buckets
        ;;
    cloudfront)
        echo "Listing CloudFront Distributions (global)"
        aws cloudfront list-distributions
        ;;
    vpc)
        echo "Listing VPCs in region: $aws_region"
        aws ec2 describe-vpcs --region "$aws_region"
        ;;
    iam)
        echo "Listing IAM Users (global)"
        aws iam list-users
        ;;
    route53)
        echo "Listing Route53 Hosted Zones (global)"
        aws route53 list-hosted-zones
        ;;
    cloudwatch)
        echo "Listing CloudWatch Alarms in region: $aws_region"
        aws cloudwatch describe-alarms --region "$aws_region"
        ;;
    cloudformation)
        echo "Listing CloudFormation Stacks in region: $aws_region"
        aws cloudformation describe-stacks --region "$aws_region"
        ;;
    lambda)
        echo "Listing Lambda Functions in region: $aws_region"
        aws lambda list-functions --region "$aws_region"
        ;;
    sns)
        echo "Listing SNS Topics in region: $aws_region"
        aws sns list-topics --region "$aws_region"
        ;;
    sqs)
        echo "Listing SQS Queues in region: $aws_region"
        aws sqs list-queues --region "$aws_region"
        ;;
    dynamodb)
        echo "Listing DynamoDB Tables in region: $aws_region"
        aws dynamodb list-tables --region "$aws_region"
        ;;
    ebs)
        echo "Listing EBS Volumes in region: $aws_region"
        aws ec2 describe-volumes --region "$aws_region"
        ;;
    *)
        echo "Invalid service: $aws_service"
        echo "Please enter a valid AWS service (e.g., ec2, s3, lambda, etc.)"
        exit 1
        ;;
esac
