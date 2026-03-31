#!/bin/bash

##########################
# Author : Praneet
# Date : 31st - March
# Version : v2 (Refactored for readability)
##########################

set +x

echo "========================================"
echo " AWS Resource Usage Tracker "
echo "========================================"

echo -e "\n[+] EC2 Instances (Running & Stopped):"
aws ec2 describe-instances --query 'Reservations[*].Instances[*].[InstanceId, State.Name, InstanceType]' --output table

echo -e "\n[+] S3 Buckets:"
aws s3api list-buckets --query 'Buckets[*].Name' --output table

echo -e "\n[+] Lambda Functions:"
aws lambda list-functions --query 'Functions[*].[FunctionName, Runtime]' --output table

echo -e "\n[+] IAM Users:"
aws iam list-users --query 'Users[*].UserName' --output table

echo -e "\n========================================"
echo " Report Complete "
echo "========================================"