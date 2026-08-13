# terraform-aws-iam-role

A reusable Terraform module for creating IAM Roles with trust policies, managed policy attachments, and optional inline policies.

## Features

- **Safe Trust Policies**: Built using `data.aws_iam_policy_document` to prevent invalid JSON structure errors.
- **Dynamic Policy Attachments**: Attach any number of AWS Managed or Custom Policy ARNs via `for_each`.
- **Optional Inline Policies**: Supports inline JSON policy attachment when explicit custom permissions are required.
- **Enforced Tagging**: Automatically injects `ManagedBy = "terraform"` into resource tags.

## Usage Example

```hcl
module "ec2_role" {
  source = "git::https://github.com/Syed-Abdullah/terraform-aws-iam-role.git?ref=v1.0.0"

  role_name        = "app-server-role"
  trusted_services = ["ec2.amazonaws.com"]

  managed_policy_arns = [
    "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore",
    "arn:aws:iam::aws:policy/CloudWatchAgentServerPolicy"
  ]

  tags = {
    Environment = "prod"
    Department  = "engineering"
  }
}
```

## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| `role_name` | Name of the IAM Role | `string` | n/a | yes |
| `trusted_services` | List of AWS service principals allowed to assume the role | `list(string)` | `["ec2.amazonaws.com"]` | no |
| `managed_policy_arns` | List of IAM policy ARNs to attach | `list(string)` | `[]` | no |
| `inline_policy_json` | Optional JSON string for inline policy | `string` | `null` | no |
| `max_session_duration` | Max session duration in seconds | `number` | `3600` | no |
| `tags` | Additional tags | `map(string)` | `{}` | no |

## Outputs

| Name | Description |
|------|-------------|
| `role_arn` | The Amazon Resource Name (ARN) of the IAM Role |
| `role_name` | The name of the IAM Role |
