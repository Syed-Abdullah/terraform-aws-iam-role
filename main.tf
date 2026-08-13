# Use native `aws_iam_policy_document` to build trust policies cleanly without raw JSON string handling.
data "aws_iam_policy_document" "trust_policy" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRole"]

    principals {
      type        = "Service"
      identifiers = var.trusted_services
    }
  }
}

resource "aws_iam_role" "this" {
  name                 = var.role_name
  assume_role_policy   = data.aws_iam_policy_document.trust_policy.json
  max_session_duration = var.max_session_duration

  # Mandatory governance tag `ManagedBy = "terraform"` merged into caller tags
  tags = merge(var.tags, {
    ManagedBy = "terraform"
  })
}

# Attach managed policies via for_each over the list of ARNs
resource "aws_iam_role_policy_attachment" "managed" {
  for_each   = toset(var.managed_policy_arns)
  role       = aws_iam_role.this.name
  policy_arn = each.value
}

# Optional inline policy resource created only if inline_policy_json is provided
resource "aws_iam_role_policy" "inline" {
  count  = var.inline_policy_json != null && var.inline_policy_json != "" ? 1 : 0
  name   = "${var.role_name}-inline-policy"
  role   = aws_iam_role.this.id
  policy = var.inline_policy_json
}
