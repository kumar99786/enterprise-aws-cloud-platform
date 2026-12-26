
# --------------------------------------------------
# AWS IAM Role
# --------------------------------------------------

resource "aws_iam_role" "this" {
  name                 = var.role_name
  description          = var.role_description
  assume_role_policy   = var.assume_role_policy
  max_session_duration = var.max_session_duration

  permissions_boundary = var.permissions_boundary

  tags = merge(var.tags, {
    Name = var.role_name
  })
}

# --------------------------------------------------
# Attach AWS Managed Policies
# --------------------------------------------------

resource "aws_iam_role_policy_attachment" "managed" {
  for_each = toset(var.managed_policy_arns)

  role       = aws_iam_role.this.name
  policy_arn = each.value
}
