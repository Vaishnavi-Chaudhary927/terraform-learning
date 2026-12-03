# AWS EC2 Instance Provisioning Using Terraform

## 1. Objective

To automate the creation of an AWS EC2 instance using Terraform instead of manually provisioning infrastructure through the AWS Management Console.

## 2. Tools and Technologies

- Terraform
- AWS EC2
- AWS IAM
- AWS VPC
- AWS CLI
- SSH
- Visual Studio Code
- macOS
- Git and GitHub

## 3. Project Configuration

| Parameter | Configuration |
|---|---|
| AWS Region | ap-south-1 (Mumbai) |
| Operating System | Ubuntu Server 26.04 LTS |
| Architecture | 64-bit (x86) |
| Instance Type | t3.micro |
| Storage | 15 GiB |
| Volume Type | gp3 |
| Instance Name | my-instance |
| Security Group | automate-sg |
| Key Pair | terra-key-ec2 |

## 4. Project Directory Structure

```text
ec2-practice/
├── terraformi.tf
├── provideri.tf
├── ec2.tf
├── terra-key-ec2
├── terra-key-ec2.pub
├── .terraform/
├── .terraform.lock.hcl
├── terraform.tfstate
└── terraform.tfstate.backup
```

Private keys and Terraform state files must not be uploaded to a public GitHub repository.

## 5. AWS Provider Configuration

The AWS provider allows Terraform to communicate with AWS APIs and manage cloud resources.

```hcl
provider "aws" {
  region = "ap-south-1"
}
```

AWS authentication was configured using the AWS CLI.

```bash
aws configure
```

## 6. Generating an SSH Key Pair

```bash
ssh-keygen
```

Two files were generated:

- `terra-key-ec2`: Private key used for SSH authentication.
- `terra-key-ec2.pub`: Public key uploaded to AWS.

### Terraform Key Pair Resource

```hcl
resource "aws_key_pair" "my_key" {
  key_name   = "terra-key-ec2"
  public_key = file("terra-key-ec2.pub")
}
```

The `file()` function reads the contents of a local file.

## 7. Default VPC

```hcl
resource "aws_default_vpc" "default" {
}
```

This resource adopts an existing default VPC or creates one if it does not exist.

A VPC provides an isolated virtual network for AWS resources.

## 8. Security Group

A security group acts as a virtual firewall that controls incoming and outgoing traffic for an EC2 instance.

The security group was associated with the default VPC using the following resource reference:

```hcl
vpc_id = aws_default_vpc.default.id
```

This also creates an implicit dependency between the VPC and the security group.

SSH access should be restricted to a trusted IP address rather than allowing unrestricted access from the internet.

## 9. EC2 Instance Configuration

```hcl
resource "aws_instance" "my_instance" {
  ami           = "ami-0cd977c8141478382"
  instance_type = "t3.micro"

  key_name = aws_key_pair.my_key.key_name

  security_groups = [
    aws_security_group.my_security_group.name
  ]

  root_block_device {
    volume_size = 15
    volume_type = "gp3"
  }

  tags = {
    Name = "my-instance"
  }
}
```

### Understanding the Arguments

| Argument | Purpose |
|---|---|
| ami | Specifies the machine image |
| instance_type | Determines computing capacity |
| key_name | Associates the SSH key pair |
| security_groups | Associates firewall rules |
| root_block_device | Configures root storage |
| volume_size | Specifies storage capacity |
| volume_type | Specifies EBS storage type |
| tags | Assigns metadata to the instance |

## 10. Terraform Workflow

```bash
terraform init
terraform validate
terraform plan
terraform apply
```

- `init`: Initializes Terraform and downloads providers.
- `validate`: Checks configuration validity.
- `plan`: Previews infrastructure changes.
- `apply`: Creates or modifies infrastructure.

## 11. Errors Encountered and Solutions

### Error 1: IAM Access Denied

AdministratorAccess was accidentally detached from the administrative IAM user.

Solution: Sign in using an authorized administrator or the account root user and restore the required permissions.

### Error 2: AMI Not Found

```text
Error: collecting instance settings: couldn't find resource
```

The AMI used in the tutorial was unavailable in the current configuration.

Solution: Select an available Ubuntu x86 AMI from the AWS EC2 Console in the Mumbai region.

Learning: AMI IDs are region-specific and can change or become unavailable over time.

### Error 3: Instance Type Not Eligible for Free Tier

```text
InvalidParameterCombination:
The specified instance type is not eligible for Free Tier.
```

The tutorial used `t2.micro`, which was not eligible under my AWS account's current Free Plan.

Solution:

```hcl
instance_type = "t3.micro"
```

Eligible instance types can be checked using:

```bash
aws ec2 describe-instance-types \
  --filters Name=free-tier-eligible,Values=true \
  --query 'InstanceTypes[].InstanceType' \
  --region ap-south-1 \
  --output table
```

## 12. Successful Deployment

Terraform successfully created the EC2 instance.

```text
Apply complete!
Resources: 1 added, 0 changed, 0 destroyed.
```

The final apply created only one resource because the supporting resources had already been processed during previous attempts.

The EC2 instance was verified through the AWS Management Console with its state displayed as Running.

## 13. Terraform State Management

```bash
terraform state list
```

Terraform state tracks the relationship between configuration files and actual infrastructure.

Expected resources:

```text
aws_default_vpc.default
aws_instance.my_instance
aws_key_pair.my_key
aws_security_group.my_security_group
```

## 14. Resource Cleanup

Before removing infrastructure, preview the destruction plan:

```bash
terraform plan -destroy
```

Review all resources carefully, particularly the default VPC, before approving any destruction.

To remove only the EC2 instance:

```bash
terraform destroy -target=aws_instance.my_instance
```

Review and clean up the remaining project-specific resources separately.

EC2, EBS storage and public IPv4 addresses may consume AWS credits.

## 15. Key Learnings

- Infrastructure provisioning using Terraform.
- AWS provider authentication.
- SSH public and private keys.
- VPC and security group configuration.
- EC2 instance provisioning.
- Resource references and implicit dependencies.
- Terraform state management.
- Troubleshooting AWS API errors.
- AWS Free Plan restrictions.
- Infrastructure security and cost management.

## 16. References

- Terraform Documentation: https://developer.hashicorp.com/terraform
- AWS EC2 Documentation: https://docs.aws.amazon.com/ec2/
- Terraform AWS Provider: https://registry.terraform.io/providers/hashicorp/aws/latest/docs

## 17. Deployment Screenshots

### Successful Terraform Apply

<img width="2048" height="1280" alt="terraform-apply" src="https://github.com/user-attachments/assets/e5ff5a1b-2688-4041-9b12-be739db70fe0" />

### EC2 Instance Running on AWS

<img width="2048" height="1280" alt="ec2-running" src="https://github.com/user-attachments/assets/0e4c95a5-e3c9-4b9a-9f5e-04777ecf1ce1" />

