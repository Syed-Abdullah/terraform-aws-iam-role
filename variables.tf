variable "role_name" {
  type        = string
  description = "The name of the IAM Role to create"
}

variable "trusted_services" {
  type        = list(string)
  default     = ["ec2.amazonaws.com"]
  description = "List of AWS Service Principal domains allowed to assume this IAM Role (e.g. ec2.amazonaws.com, lambda.amazonaws.com)"
}

variable "managed_policy_arns" {
  type        = list(string)
  default     = []
  description = "List of IAM Managed Policy ARNs to attach to the role"
}

variable "inline_policy_json" {
  type        = string
  default     = null
  description = "Optional raw JSON string for an inline policy document to attach directly to the role"
}

variable "tags" {
  type        = map(string)
  default     = {}
  description = "Key-value map of resource tags"
}

variable "max_session_duration" {
  type        = number
  default     = 3600
  description = "Maximum CLI/API session duration in seconds (3600 to 43200)"
}
