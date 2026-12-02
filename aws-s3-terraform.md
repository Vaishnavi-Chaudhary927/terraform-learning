# Creating an AWS S3 Bucket Using Terraform

## 1. Objective

To understand how Terraform connects with AWS and automates the creation and management of cloud infrastructure using Infrastructure as Code (IaC).

## 2. Tools Used

- Terraform
- AWS CLI v2
- AWS IAM
- Amazon S3
- macOS Terminal
- Vim Editor
- Git and GitHub

## 3. Installing AWS CLI

Installed AWS CLI on macOS using the following commands:

```bash
curl "https://awscli.amazonaws.com/AWSCLIV2.pkg" -o "AWSCLIV2.pkg"
sudo installer -pkg AWSCLIV2.pkg -target /
```

Verified the installation:

```bash
aws --version
```

## 4. AWS Authentication

Learned two methods of connecting AWS CLI with AWS:

```bash
aws login
```

Browser-based authentication using AWS credentials.

```bash
aws configure
```

Authentication using an access key ID and secret access key.

Verified the authenticated identity:

```bash
aws sts get-caller-identity
```

### Security practices learned

- Avoid using the root account for everyday operations.
- Use IAM identities with appropriate permissions.
- Enable Multi-Factor Authentication (MFA).
- Prefer temporary credentials over long-term access keys.
- Never expose AWS credentials on GitHub.
- Revoke exposed access keys immediately.

## 5. Configuring the AWS Provider

File: `terraform.tf`

```hcl
terraform {
  required_providers {
    aws = {
      source  = "hashicorp/aws"
      version = "~> 6.0"
    }
  }
}

provider "aws" {
  region = "ap-south-1"
}
```

The AWS provider allows Terraform to communicate with AWS APIs.

Region used: Asia Pacific (Mumbai).

## 6. Creating an S3 Bucket

File: `s3.tf`

```hcl
resource "aws_s3_bucket" "my_bucket" {
  bucket = "terraform-hehe-2026-927"
}
```

- `resource`: Defines infrastructure.
- `aws_s3_bucket`: Resource type.
- `my_bucket`: Terraform's internal resource name.
- `bucket`: Actual bucket name in AWS.

The bucket name shown is an example from this practice and must be available before creation.

## 7. Terraform Workflow

```bash
terraform init
terraform fmt
terraform validate
terraform plan
terraform apply
```

| Command | Purpose |
|---|---|
| terraform init | Initializes Terraform and installs providers |
| terraform fmt | Formats configuration files |
| terraform validate | Validates the configuration |
| terraform plan | Previews infrastructure changes |
| terraform apply | Creates or modifies infrastructure |
| terraform state list | Lists managed resources |
| terraform destroy | Destroys managed infrastructure |

## 8. Errors Encountered and Solutions

### Error 1: Unable to locate credentials

Cause: AWS CLI was not authenticated.

Solution: Configure AWS authentication.

### Error 2: Invalid endpoint URL

Cause: Entered `None` as the AWS region.

Solution: Configure a valid AWS region such as `ap-south-1`.

### Error 3: Duplicate provider configuration

Cause: Defined the default AWS provider in both `terraform.tf` and `provider.tf`.

Solution: Removed the duplicate provider configuration.

Learning: Terraform reads all `.tf` files within the same directory as a single configuration.

### Error 4: Invalid S3 bucket name

Cause: The bucket name contained spaces.

Solution: Used lowercase letters, numbers and hyphens.

Learning: Standard S3 bucket names in the shared namespace must be globally unique and follow AWS naming rules.

### Error 5: Bucket not visible in AWS Console

Cause: Running `terraform plan` does not create infrastructure.

Solution: Run `terraform apply` and verify successful creation in the AWS Console.

## 9. Terraform State

Terraform maintains information about managed infrastructure in `terraform.tfstate`.

```bash
terraform state list
```

State files may contain sensitive information and should not be uploaded to a public GitHub repository.

## 10. Resource Cleanup

To delete only the practice S3 bucket:

```bash
terraform destroy -target=aws_s3_bucket.my_bucket
```

Review the destruction plan before approving it.

Running `terraform destroy` without a target can destroy all resources managed by the current Terraform state.

## 11. Key Learnings

- Infrastructure as Code (IaC)
- AWS CLI installation and authentication
- IAM users and MFA
- AWS providers and regions
- Terraform resource blocks
- Terraform execution workflow
- Terraform state management
- Targeted resource destruction
- Troubleshooting Terraform errors
- AWS security and cost management

## Outcome

Practiced provisioning an Amazon S3 bucket using Terraform instead of manually creating infrastructure through the AWS Management Console. 
