# Extracted from *Claude Code for Infrastructure* by Jordan Roth.
# Adapt to your repo — do not copy blindly into production.

data "aws_iam_policy_document" "mcp_readonly" {
  statement {
    sid    = "ReadInfraState"
    effect = "Allow"
    actions = [
      "ec2:Describe*",
      "ec2:Get*",
      "ec2:List*",
      "rds:Describe*",
      "rds:List*",
      "ecs:Describe*",
      "ecs:List*",
      "elasticloadbalancing:Describe*",
      "cloudwatch:GetMetricData",
      "cloudwatch:GetMetricStatistics",
      "cloudwatch:ListMetrics",
      "logs:DescribeLogGroups",
      "logs:GetLogEvents",
      "logs:FilterLogEvents",
      "s3:ListBucket",
      "s3:GetObject",
      "sts:GetCallerIdentity"
    ]
    resources = ["*"]
  }

  statement {
    sid    = "ExplicitDenyMutations"
    effect = "Deny"
    actions = [
      "ec2:*",
      "rds:*",
      "ecs:*",
      "s3:Delete*",
      "s3:Put*"
    ]
    not_actions = [
      "ec2:Describe*",
      "rds:Describe*",
      "ecs:Describe*"
    ]
    resources = ["*"]
  }
}
