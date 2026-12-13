# Netflix-Inspired Frontend — AWS S3 + Terraform

This project deploys the supplied Netflix-inspired static HTML page to an Amazon S3 static website using Terraform.

## Architecture

Browser → Amazon S3 Static Website Hosting

Terraform creates:
- An S3 bucket with a generated unique suffix
- S3 static website hosting (`index.html`)
- Public-read bucket policy for website objects
- The uploaded `index.html` object

## Prerequisites

- AWS account
- Terraform 1.5+
- AWS CLI configured with credentials that can create/manage S3 buckets and bucket policies

Configure credentials, for example:

```bash
aws configure
```

## Deploy

Run these commands from this project directory:

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

Type `yes` when Terraform asks for confirmation.

After deployment, get the website URL:

```bash
terraform output website_endpoint
```

Open the printed URL in your browser.

## Update the website

Replace `index.html` with your updated page, then run:

```bash
terraform apply
```

## Destroy resources

When finished, remove the resources created by this project:

```bash
terraform destroy
```

Type `yes` to confirm.

## Important AWS note

S3 website hosting uses a public HTTP endpoint. The bucket policy in this demo grants public read access to website objects. Your AWS account or organization may have account-level S3 Block Public Access settings or policies that prevent public buckets; those settings must permit this lab configuration for the website to be publicly reachable. Do not use this public-bucket setup for private or sensitive content.

This is a Netflix-inspired educational frontend, not an official Netflix service.
