# Step 1: Project Setup and S3 Bucket Creation

## Objective

The goal of this step was to initialize the Terraform project structure, configure the AWS provider, and provision an Amazon S3 bucket that will later store the static website files.

## Files Created

* versions.tf
  
* provider.tf
* variables.tf
* terraform.tfvars
* main.tf
* output.tf

## Implementation

Configured Terraform to use the AWS provider and specified the AWS region where resources will be created.

Defined a variable for the S3 bucket name to make the configuration reusable and easier to maintain.

Created an Amazon S3 bucket using Terraform and exported the bucket name as an output value.

## Terraform Resources Used

### aws_s3_bucket

Creates an Amazon S3 bucket that will be used to store the website files.

![S3 Bucket](screenshots/s3-bucket-created.png)


## Commands Executed

terraform init

terraform validate

terraform plan

terraform apply


![Terraform Apply](screenshots/terraform-apply.png)


## Concepts Learned

* Terraform Providers
* Variables and Input Values
* Terraform Resource Blocks
* Terraform Outputs
* Infrastructure as Code (IaC)
* Amazon S3 Basics

## Outcome

Successfully provisioned an Amazon S3 bucket named:

rajshri-static-website-11122003

using Terraform.


[def]: screenshots/s3-bucket-created.png