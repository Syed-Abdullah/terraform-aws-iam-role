output "role_arn" {
  description = "The Amazon Resource Name (ARN) specifying the IAM Role"
  value       = aws_iam_role.this.arn
}

output "role_name" {
  description = "The name of the created IAM Role"
  value       = aws_iam_role.this.name
}
