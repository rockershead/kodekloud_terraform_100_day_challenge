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

  

  depends_on = [aws_dynamodb_table.dynamodb_table]
}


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

resource "aws_iam_policy" "readonly_policy" {
  name = var.KKE_POLICY_NAME

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect = "Allow"
      Action = [
        "dynamodb:GetItem",
        "dynamodb:Scan",
        "dynamodb:Query"
      ]
      Resource = aws_dynamodb_table.dynamodb_table.arn
    }]
  })
}

resource "aws_iam_role_policy_attachment" "attach" {
  role       = aws_iam_role.dynamodb_role.name
  policy_arn = aws_iam_policy.readonly_policy.arn
}