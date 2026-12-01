resource "aws_ssm_parameter" "idp_load_test_client_id" {
  name             = "idp_load_test_client_id"
  type             = "SecureString"
  value_wo         = var.idp_load_test_client_id
  value_wo_version = 1
  tags             = var.common_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_load_test_username" {
  name             = "idp_load_test_username"
  type             = "SecureString"
  value_wo         = var.idp_load_test_username
  value_wo_version = 1
  tags             = var.common_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_load_test_password" {
  name             = "idp_load_test_password"
  type             = "SecureString"
  value_wo         = var.idp_load_test_password
  value_wo_version = 1
  tags             = var.common_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_load_test_totp_secret" {
  name             = "idp_load_test_totp_secret"
  type             = "SecureString"
  value_wo         = var.idp_load_test_totp_secret
  value_wo_version = 1
  tags             = var.common_tags

  lifecycle {
    prevent_destroy = true
  }
}