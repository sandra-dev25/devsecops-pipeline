# DevSecOps Pipeline on AWS

This lab uses three existing EC2 instances in AWS Mumbai (`ap-south-1`).
The instances were launched manually and then imported into Terraform state
without recreating or modifying them.

## Infrastructure imported

| EC2 role | Terraform address | Instance type | Root EBS storage |
|---|---|---|---|
| Jenkins controller | `aws_instance.jenkins` | `t2.small` | 20 GiB gp3 |
| Jenkins build agent | `aws_instance.build` | `t2.medium` | 30 GiB gp3 |
| SonarQube server | `aws_instance.sonar` | `t2.medium` | 30 GiB gp3 |

Terraform captured the root EBS settings and security group attachments as
part of each EC2 instance configuration. Importing the security groups as
separate Terraform resources is pending. Jenkins, build tools, and SonarQube
are set up separately on the servers.

## How the import worked

1. Configured the AWS provider for `ap-south-1` in `providers.tf`.
2. Mapped the three existing EC2 instance IDs to Terraform resource addresses
   in `imports.tf`.
3. Ran `terraform init` to install the AWS provider.
4. Ran `terraform plan -generate-config-out=instances.tf` to generate
   configuration from the live instances.
5. Backed up and corrected the generated configuration.
6. Reviewed a plan showing `3 to import, 0 to add, 0 to change, 0 to destroy`.
7. Saved and applied the import-only plan.

## Troubleshooting

- **AWS access denied.** The Terraform workstation's IAM role could
  authenticate to AWS but lacked `ec2:DescribeInstances`. I added read-only
  EC2 describe permissions scoped to `ap-south-1`.
- **Generated configuration failed validation.** Terraform generated
  read-only fields such as `public_ip` and `arn`, and included both the launch
  template ID and name. I removed the read-only fields and kept the launch
  template ID and version. The next plan showed zero infrastructure changes.

## Verify the import

```bash
terraform state list
terraform plan
```

The state should list all three EC2 resources. A clean follow-up plan should
report no changes. Terraform state, saved plans, and private keys stay out
of Git.

## Docker Hub credentials in AWS Secrets Manager

Terraform creates `devsecops/dockerhub` in `ap-south-1`. The secret
contains the Docker Hub username and access token.

The token is supplied at runtime through an ephemeral Terraform variable
and written using `secret_string_wo`, keeping it out of Terraform plan
and state files. The repository contains the configuration only.

The Build EC2 uses the `devsecops-build-role` IAM role to retrieve this
one secret. I verified access from Build by retrieving only the version ID
in the CLI output. Jenkins will use this access in the image publish stage.

### Build server IAM import

The Build EC2's IAM role, inline policy, and instance profile were
created in AWS and then imported into Terraform. The inline policy
grants `secretsmanager:GetSecretValue` for the Docker Hub secret only.
The Build EC2 configuration references the imported instance profile.

During the import, I fixed a missing `iam:GetInstanceProfile` permission,
corrected a quoted Terraform reference, and matched the role description
already in AWS. I reviewed and applied a plan showing
`3 to import, 0 to add, 0 to change, 0 to destroy`, then verified all
three IAM resources in Terraform state.
