output "kke_dynamodb_table" {
  value = aws_dynamodb_table.dynamodb_table.name
}

output "kke_iam_role_name" {
  value = aws_iam_role.dynamodb_role.name
}

output "kke_iam_policy_name" {
  value = var.KKE_POLICY_NAME
}  