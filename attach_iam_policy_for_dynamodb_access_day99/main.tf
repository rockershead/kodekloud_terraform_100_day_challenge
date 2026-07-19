resource "aws_dynamodb_table" "dynamodb_table" {
  name           = var.KKE_TABLE_NAME
  billing_mode   = "PROVISIONED"
  read_capacity  = 20
  write_capacity = 20
  hash_key       = "UserId"
  range_key      = "GameTitle"

  attribute {
    name = "UserId"
    type = "S"
  }

  attribute {
    name = "GameTitle"
    type = "S"
  }

  

  

}

resource "aws_iam_role" "dynamodb_role" {
  name               = var.KKE_ROLE_NAME
  
  assume_role_policy = data.aws_iam_policy_document.assume_get_config_lambda_role.json

  inline_policy {
    name   = var.KKE_POLICY_NAME
    policy = data.aws_iam_policy_document.dynamodb_role_permissions.json
  }

  depends_on = [aws_dynamodb_table.dynamodb_table]
}

//can create any assume role for this exercise
data "aws_iam_policy_document" "assume_get_config_lambda_role" {
  statement {
    effect = "Allow"

    principals {
      type        = "Service"
      identifiers = ["lambda.amazonaws.com"]
    }

    actions = ["sts:AssumeRole"]
  }
}
data "aws_iam_policy_document" "dynamodb_role_permissions" {


  statement {
    actions = [

      "dynamodb:GetItem",
      "dynamodb:Scan",
      "dynamodb:Query"

    ]

    resources = [
      aws_dynamodb_table.dynamodb_table.arn

    ]

    effect = "Allow"
  }

}
