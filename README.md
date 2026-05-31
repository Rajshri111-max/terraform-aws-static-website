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

## Step 3: Create CloudFront Origin Access Control (OAC)

Created an Origin Access Control (OAC) resource to allow CloudFront to securely access the S3 bucket.

![OAC Files](screenshots/oac-created.png)


### Why OAC?

Instead of making the S3 bucket publicly accessible, CloudFront uses OAC to authenticate itself when requesting files from the bucket. This improves security by ensuring that users can only access content through CloudFront.

### Terraform Resource

* aws_cloudfront_origin_access_control

### Concepts Learned

* CloudFront Origins
* Origin Access Control (OAC)
* Secure access to S3
* AWS Signature Version 4 (SigV4)

---

## Step 4: Create CloudFront Distribution

Created a CloudFront distribution to deliver website content globally through AWS edge locations.

![dist Files](screenshots/cloudfront-distribution.png)



### Features Configured

* S3 bucket as the origin
* HTTPS redirection
* Default root object set to index.html
* Global content delivery using cloud front location 


### Terraform Resource

* aws_cloudfront_distribution

### Concepts Learned

* Content Delivery Networks (CDN)
* CloudFront Distributions
* Origins and Cache Behavior
* HTTPS Redirection

---

## Step 5: Configure S3 Bucket Policy

Created an S3 bucket policy that allows only the CloudFront distribution to access objects stored in the bucket.

![policy Files](screenshots/bucket-policy.png)


### Security Benefits

* S3 bucket remains private
* Direct public access is blocked
* Only CloudFront can retrieve website files

### Terraform Resources

* aws_iam_policy_document
* aws_s3_bucket_policy

### Concepts Learned

* IAM Policy Documents
* Resource-based Policies
* Least Privilege Access
* CloudFront to S3 Authorization

## Project Outcome

Successfully deployed a static website on AWS using Terraform.

![s3website Files](screenshots/Deployed-website.png)

### Architecture

User → CloudFront → Origin Access Control (OAC) → Private S3 Bucket

![architecture Files](screenshots/aws_s3_architecture.png)

Users access the website through Amazon CloudFront. CloudFront securely retrieves website files from a private Amazon S3 bucket using Origin Access Control (OAC). Terraform is used to provision and manage all AWS resources as Infrastructure as Code.

### Technologies Used

* Terraform
* AWS S3
* AWS CloudFront
* IAM Policies
* HTML
* CSS
* JavaScript

### Key Learnings

* Infrastructure as Code (IaC)
* Terraform Resource Management
* AWS CloudFront Configuration
* Secure S3 Access with OAC
* Static Website Hosting
* Terraform Variables and Outputs

### Future Improvements

* Add custom domain using Route 53
* Configure SSL certificate with ACM
* Implement CI/CD using GitHub Actions
* Store Terraform state remotely in S3
* Enable Terraform state locking with DynamoDB



