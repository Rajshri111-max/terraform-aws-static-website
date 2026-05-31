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






# Step 2: Upload Static Website Files to Amazon S3

## Objective

The goal of this step was to upload the static website files to the S3 bucket using Terraform so that the bucket can serve as the origin for the website.

## Website Files

* index.html
* style.css
* script.js

## Implementation

Used Terraform aws_s3_object resources to upload the website files from the local machine to the S3 bucket.

Each file was assigned an appropriate content type to ensure browsers correctly interpret the content.

## Terraform Resources Used

### aws_s3_object

Uploads individual files into an Amazon S3 bucket.

Resources created:


* aws_s3_object.index
* aws_s3_object.css
* aws_s3_object.js

## Concepts Learned

* S3 Objects
* Static Website File Structure
* Terraform Resource Dependencies
* File Upload Automation
* Content Types (HTML, CSS, JavaScript)

## Outcome

Successfully uploaded all website assets to the S3 bucket:

## Uploaded Website Files

![S3 Files](screenshots/s3-files-uploaded.png)


* index.html
* style.css
* script.js

The bucket now contains the complete static website content and is ready to be integrated with CloudFront in the next phase.
