data "aws_iam_policy_document" "platform_app_assume" {
  statement {
    effect  = "Allow"
    actions = ["sts:AssumeRoleWithWebIdentity"]

    principals {
      type        = "Federated"
      identifiers = [var.oidc_provider_arn]
    }

    condition {
      test     = "StringEquals"
      variable = "${var.oidc_provider_url}:aud"
      values   = ["sts.amazonaws.com"]
    }

    condition {
      test     = "StringEquals"
      variable = "${var.oidc_provider_url}:sub"
      values   = ["system:serviceaccount:platform-apps:platform-app-sa"]
    }
  }
}

resource "aws_iam_role" "platform_app" {
  name               = "${var.name_prefix}-platform-app-irsa"
  assume_role_policy = data.aws_iam_policy_document.platform_app_assume.json
}

data "aws_iam_policy_document" "platform_app_s3" {
  statement {
    sid       = "ListArtifactsBucket"
    effect    = "Allow"
    actions   = ["s3:ListBucket"]
    resources = [var.artifacts_bucket]
  }

  statement {
    sid    = "ReadWriteArtifactsPrefix"
    effect = "Allow"
    actions = [
      "s3:GetObject",
      "s3:PutObject"
    ]
    resources = ["${var.artifacts_bucket}/apps/*"]
  }

  statement {
    sid    = "UseArtifactsKmsKey"
    effect = "Allow"
    actions = [
      "kms:Decrypt",
      "kms:GenerateDataKey"
    ]
    resources = [var.artifacts_kms_arn]
  }
}

resource "aws_iam_role_policy" "platform_app" {
  name   = "${var.name_prefix}-platform-app-s3-policy"
  role   = aws_iam_role.platform_app.id
  policy = data.aws_iam_policy_document.platform_app_s3.json
}
