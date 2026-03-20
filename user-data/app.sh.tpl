#!/bin/bash
yum update -y

# Install AWS CLI
yum install -y aws-cli

# Install simple web server
yum install -y httpd
systemctl start httpd
systemctl enable httpd

# Dummy Transaction Service Page
echo "Transaction Service Running on $(hostname)" > /var/www/html/index.html