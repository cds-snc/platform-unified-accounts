locals {
  idp_container_env = [
    {
      "name"  = "ZITADEL_EXTERNALDOMAIN",
      "value" = var.domain
    },
    {
      "name"  = "ZITADEL_DEFAULTINSTANCE_FEATURES_LOGINV2_BASEURI"
      "value" = "https://${var.domain}"
    },
    {
      "name"  = "ZITADEL_DEFAULTINSTANCE_LOGINPOLICY_DEFAULTREDIRECTURI"
      "value" = "https://${var.domain}/account"
    },
    {
      "name"  = "ZITADEL_OIDC_DEFAULTLOGINURLV2"
      "value" = "https://${var.domain}/login?authRequest="
    },
    {
      "name"  = "ZITADEL_OIDC_DEFAULTLOGOUTURLV2"
      "value" = "https://${var.domain}/logout?post_logout_redirect="
    },
    {
      "name"  = "ZITADEL_SAML_DEFAULTLOGINURLV2"
      "value" = "https://${var.domain}/login?samlRequest="
    },
    {
      "name"  = "ZITADEL_SYSTEMDEFAULTS_MULTIFACTORS_OTP_ISSUER"
      "value" = "GC Platform - Platforme GC"
    }
  ]
  idp_container_secrets = [
    {
      "name"      = "ZITADEL_DATABASE_POSTGRES_DATABASE"
      "valueFrom" = aws_ssm_parameter.idp_database.arn
    },
    {
      "name"      = "ZITADEL_DATABASE_POSTGRES_HOST"
      "valueFrom" = aws_ssm_parameter.idp_database_host.arn
    },
    {
      "name"      = "ZITADEL_DATABASE_POSTGRES_USER_USERNAME"
      "valueFrom" = aws_ssm_parameter.idp_database_username.arn
    },
    {
      "name"      = "ZITADEL_DATABASE_POSTGRES_USER_PASSWORD"
      "valueFrom" = aws_ssm_parameter.idp_database_password.arn
    },
    {
      "name"      = "ZITADEL_DATABASE_POSTGRES_ADMIN_USERNAME"
      "valueFrom" = aws_ssm_parameter.idp_database_admin_username.arn
    },
    {
      "name"      = "ZITADEL_DATABASE_POSTGRES_ADMIN_PASSWORD"
      "valueFrom" = aws_ssm_parameter.idp_database_admin_password.arn
    },
    {
      "name"      = "ZITADEL_FIRSTINSTANCE_ORG_HUMAN_USERNAME"
      "valueFrom" = aws_ssm_parameter.idp_admin_username.arn
    },
    {
      "name"      = "ZITADEL_FIRSTINSTANCE_ORG_HUMAN_PASSWORD"
      "valueFrom" = aws_ssm_parameter.idp_admin_password.arn
    },
    {
      "name"      = "ZITADEL_FIRSTINSTANCE_ORG_LOGINCLIENT_MACHINE_USERNAME"
      "valueFrom" = aws_ssm_parameter.idp_loginclient_machine_username.arn
    },
    {
      "name"      = "ZITADEL_MASTERKEY"
      "valueFrom" = aws_ssm_parameter.idp_secret_key.arn
    },
  ]
  login_container_env = [
    {
      "name"  = "ZITADEL_API_URL",
      "value" = "http://idp:8080"
    },
    {
      "name"  = "APP_HOST",
      "value" = var.domain
    },
    {
      "name"  = "CUSTOM_REQUEST_HEADERS",
      "value" = "Host:${var.domain}"
    },
    {
      "name"  = "GTM_ID",
      "value" = var.idp_login_gtm_id
    },
    {
      "name"  = "HOSTNAME",
      "value" = "0.0.0.0"
    },
    {
      "name"  = "RUNTIME_METRICS",
      "value" = "1"
    },
  ]
  login_container_secrets = [
    {
      "name"      = "REDIS_URL",
      "valueFrom" = aws_ssm_parameter.idp_login_redis_url.arn
    },
    {
      "name"      = "ZITADEL_SERVICE_USER_TOKEN",
      "valueFrom" = aws_ssm_parameter.idp_loginclient_pat.arn
    },
    {
      "name"      = "ZITADEL_SESSION_COOKIE_SECRET"
      "valueFrom" = aws_ssm_parameter.idp_session_cookie_secret.arn
    },
    {
      "name"      = "ZITADEL_ORGANIZATION",
      "valueFrom" = aws_ssm_parameter.idp_zitadel_org.arn
    },
    {
      "name"      = "HCAPTCHA_SECRET",
      "valueFrom" = aws_ssm_parameter.idp_hcaptcha_secret.arn
    },
    {
      "name"      = "HCAPTCHA_SITE_KEY",
      "valueFrom" = aws_ssm_parameter.idp_hcaptcha_site_key.arn
    },
    {
      "name"      = "FRESHDESK_API_URL",
      "valueFrom" = aws_ssm_parameter.idp_freshdesk_api_url.arn
    },
    {
      "name"      = "FRESHDESK_API_KEY",
      "valueFrom" = aws_ssm_parameter.idp_freshdesk_api_key.arn
    },
    {
      "name"      = "FRESHDESK_PRODUCT_ID",
      "valueFrom" = aws_ssm_parameter.idp_freshdesk_product_id.arn
    },
    {
      "name"      = "FRESHDESK_GROUP_ID",
      "valueFrom" = aws_ssm_parameter.idp_freshdesk_group_id.arn
    },
    {
      "name"      = "FRESHDESK_TAGS",
      "valueFrom" = aws_ssm_parameter.idp_freshdesk_tags.arn
    },
    {
      "name"      = "NOTIFY_API_KEY",
      "valueFrom" = aws_ssm_parameter.idp_notify_api_key.arn
    },
    {
      "name"      = "TEMPLATE_ID",
      "valueFrom" = aws_ssm_parameter.idp_notify_template_id.arn
    },
    {
      "name"      = "PASSWORD_RESET_SECRET",
      "valueFrom" = aws_ssm_parameter.idp_password_reset_secret.arn
    }
  ]

  idp_efs_mount_points = var.enable_efs ? [{
    sourceVolume  = "idp-data"
    containerPath = "/idp"
    readOnly      = false
  }] : []
  idp_efs_task_volume = var.enable_efs ? [{
    name = "idp-data"
    efs_volume_configuration = {
      file_system_id          = aws_efs_file_system.idp[0].id
      transit_encryption      = "ENABLED"
      transit_encryption_port = 2049
      authorization_config = {
        access_point_id = aws_efs_access_point.idp[0].id
        iam             = "ENABLED"
      }
    }
  }] : []
}

resource "aws_service_discovery_private_dns_namespace" "idp_ecs" {
  name        = "ecs.local"
  description = "DNS namespace used to provide service discovery for IdP ECS services to allow for communication within the VPC"
  vpc         = module.idp_vpc.vpc_id
}

resource "aws_service_discovery_http_namespace" "idp_ecs" {
  name        = "idp"
  description = "Service Connect namespace for IdP ECS service-to-service communication"
  tags        = local.common_tags
}


module "idp_ecs" {
  source = "github.com/cds-snc/terraform-modules//ecs?ref=v14.0.1"

  cluster_name     = "idp"
  service_name     = "idp"
  task_cpu         = var.idp_task_cpu
  task_memory      = var.idp_task_memory
  cpu_architecture = "ARM64"

  cluster_capacity_provider      = var.idp_cluster_capacity_provider
  service_use_latest_task_def    = true
  container_image_track_deployed = true

  # Scaling
  enable_autoscaling         = true
  desired_count              = var.idp_task_desired_count
  autoscaling_min_capacity   = var.idp_task_min_capacity
  autoscaling_max_capacity   = var.idp_task_max_capacity
  ecs_scale_cpu_threshold    = 30
  ecs_scale_memory_threshold = 30

  # Task definition
  container_image                     = "${aws_ecr_repository.repo["idp"].repository_url}:latest"
  container_command                   = ["start", "--masterkeyFromEnv", "--tlsMode", "external", "--config", "/app/config.yaml"]
  container_host_port                 = 8080
  container_port                      = 8080
  container_environment               = local.idp_container_env
  container_secrets                   = local.idp_container_secrets
  container_read_only_root_filesystem = true

  container_linux_parameters = {
    capabilities = {
      add  = []
      drop = ["ALL"]
    }
  }

  task_exec_role_policy_documents = [
    data.aws_iam_policy_document.idp_ecs_task_ssm_parameters.json,
  ]

  task_role_policy_documents = data.aws_iam_policy_document.efs_write[*].json

  enable_execute_command = false

  container_mount_points = local.idp_efs_mount_points
  task_volume            = local.idp_efs_task_volume

  lb_target_group_arns = [
    for protocol_version in local.protocol_versions : {
      target_group_arn = aws_lb_target_group.idp_internal[protocol_version].arn
      container_name   = "idp"
      container_port   = 8080
    }
  ]
  subnet_ids         = module.idp_vpc.private_subnet_ids
  security_group_ids = [aws_security_group.idp_ecs.id]

  service_connect_enabled                = true
  service_connect_app_protocol           = "http2"
  service_connect_namespace_arn          = aws_service_discovery_http_namespace.idp_ecs.arn
  service_connect_tls_enabled            = true
  service_connect_tls_cert_authority_arn = aws_acmpca_certificate_authority.ecs_service_connect.arn
  service_discovery_enabled              = true
  service_discovery_namespace_id         = aws_service_discovery_private_dns_namespace.idp_ecs.id

  billing_tag_value = var.billing_tag_value

  depends_on = [
    module.idp_database
  ]
}

module "login_ecs" {
  source = "github.com/cds-snc/terraform-modules//ecs?ref=v14.0.1"

  create_cluster   = false
  cluster_name     = "idp"
  service_name     = "idp-login"
  task_cpu         = var.idp_login_task_cpu
  task_memory      = var.idp_login_task_memory
  cpu_architecture = "ARM64"

  service_use_latest_task_def    = true
  container_image_track_deployed = true

  # Scaling
  enable_autoscaling         = true
  desired_count              = var.idp_login_task_desired_count
  autoscaling_min_capacity   = var.idp_login_task_min_capacity
  autoscaling_max_capacity   = var.idp_login_task_max_capacity
  ecs_scale_cpu_threshold    = 30
  ecs_scale_memory_threshold = 30

  # Task definition
  container_image                     = "${aws_ecr_repository.repo["idp-login"].repository_url}:latest"
  container_host_port                 = 3000
  container_port                      = 3000
  container_environment               = local.login_container_env
  container_secrets                   = local.login_container_secrets
  container_read_only_root_filesystem = false

  container_linux_parameters = {
    capabilities = {
      add  = []
      drop = ["ALL"]
    }
  }

  task_exec_role_policy_documents = [
    data.aws_iam_policy_document.login_ecs_task_ssm_parameters.json,
  ]

  task_role_policy_documents = data.aws_iam_policy_document.efs_write[*].json

  enable_execute_command = false

  container_mount_points = local.idp_efs_mount_points
  task_volume            = local.idp_efs_task_volume

  lb_target_group_arn = aws_lb_target_group.idp_login.arn
  subnet_ids          = module.idp_vpc.private_subnet_ids
  security_group_ids  = [aws_security_group.idp_login_ecs.id]

  service_connect_enabled                = true
  service_connect_app_protocol           = "http"
  service_connect_namespace_arn          = aws_service_discovery_http_namespace.idp_ecs.arn
  service_connect_tls_enabled            = true
  service_connect_tls_cert_authority_arn = aws_acmpca_certificate_authority.ecs_service_connect.arn
  service_discovery_enabled              = true
  service_discovery_namespace_id         = aws_service_discovery_private_dns_namespace.idp_ecs.id

  billing_tag_value = var.billing_tag_value

  depends_on = [
    module.idp_ecs
  ]
}

#
# IAM policies
#
data "aws_iam_policy_document" "idp_ecs_task_ssm_parameters" {
  statement {
    sid    = "GetSSMParameters"
    effect = "Allow"
    actions = [
      "ssm:GetParameter",
      "ssm:GetParameters",
    ]
    resources = [
      aws_ssm_parameter.idp_admin_username.arn,
      aws_ssm_parameter.idp_admin_password.arn,
      aws_ssm_parameter.idp_database.arn,
      aws_ssm_parameter.idp_database_host.arn,
      aws_ssm_parameter.idp_database_username.arn,
      aws_ssm_parameter.idp_database_password.arn,
      aws_ssm_parameter.idp_database_admin_username.arn,
      aws_ssm_parameter.idp_database_admin_password.arn,
      aws_ssm_parameter.idp_loginclient_machine_username.arn,
      aws_ssm_parameter.idp_secret_key.arn,
    ]
  }
}

data "aws_iam_policy_document" "login_ecs_task_ssm_parameters" {
  statement {
    sid    = "GetSSMParameters"
    effect = "Allow"
    actions = [
      "ssm:GetParameter",
      "ssm:GetParameters",
    ]
    resources = [
      aws_ssm_parameter.idp_hcaptcha_secret.arn,
      aws_ssm_parameter.idp_hcaptcha_site_key.arn,
      aws_ssm_parameter.idp_freshdesk_api_url.arn,
      aws_ssm_parameter.idp_freshdesk_api_key.arn,
      aws_ssm_parameter.idp_freshdesk_product_id.arn,
      aws_ssm_parameter.idp_freshdesk_group_id.arn,
      aws_ssm_parameter.idp_freshdesk_tags.arn,
      aws_ssm_parameter.idp_login_redis_url.arn,
      aws_ssm_parameter.idp_loginclient_pat.arn,
      aws_ssm_parameter.idp_zitadel_org.arn,
      aws_ssm_parameter.idp_notify_api_key.arn,
      aws_ssm_parameter.idp_notify_template_id.arn,
      aws_ssm_parameter.idp_password_reset_secret.arn,
      aws_ssm_parameter.idp_session_cookie_secret.arn,
    ]
  }
}

data "aws_iam_policy_document" "efs_write" {
  count = var.enable_efs ? 1 : 0

  statement {
    effect = "Allow"
    actions = [
      "elasticfilesystem:ClientWrite",
      "elasticfilesystem:ClientMount",
      "elasticfilesystem:DescribeMountTargets",
    ]
    resources = [
      aws_efs_file_system.idp[0].arn
    ]
  }
}

#
# SSM Parameters
#
resource "aws_ssm_parameter" "idp_secret_key" {
  name             = "idp_secret_key"
  type             = "SecureString"
  value_wo         = var.idp_secret_key
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_password_reset_secret" {
  name             = "idp_password_reset_secret"
  type             = "SecureString"
  value_wo         = var.idp_password_reset_secret
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_session_cookie_secret" {
  name             = "idp_session_cookie_secret"
  type             = "SecureString"
  value_wo         = var.idp_session_cookie_secret
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_admin_username" {
  name             = "idp_admin_username"
  type             = "SecureString"
  value_wo         = var.idp_admin_username
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_admin_password" {
  name             = "idp_admin_password"
  type             = "SecureString"
  value_wo         = var.idp_admin_password
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_loginclient_machine_username" {
  name             = "idp_loginclient_machine_username"
  type             = "SecureString"
  value_wo         = var.idp_loginclient_machine_username
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}
resource "aws_ssm_parameter" "idp_loginclient_pat" {
  name             = "idp_loginclient_pat"
  type             = "SecureString"
  value_wo         = var.idp_loginclient_pat
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_zitadel_org" {
  name             = "idp_zitadel_org"
  type             = "SecureString"
  value_wo         = var.idp_zitadel_org
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_hcaptcha_secret" {
  name             = "idp_hcaptcha_secret"
  type             = "SecureString"
  value_wo         = var.idp_hcaptcha_secret
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_hcaptcha_site_key" {
  name             = "idp_hcaptcha_site_key"
  type             = "SecureString"
  value_wo         = var.idp_hcaptcha_site_key
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_freshdesk_api_url" {
  name             = "idp_freshdesk_api_url"
  type             = "SecureString"
  value_wo         = var.idp_freshdesk_api_url
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_freshdesk_api_key" {
  name             = "idp_freshdesk_api_key"
  type             = "SecureString"
  value_wo         = var.idp_freshdesk_api_key
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_freshdesk_product_id" {
  name             = "idp_freshdesk_product_id"
  type             = "SecureString"
  value_wo         = var.idp_freshdesk_product_id
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_freshdesk_group_id" {
  name             = "idp_freshdesk_group_id"
  type             = "SecureString"
  value_wo         = var.idp_freshdesk_group_id
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_freshdesk_tags" {
  name             = "idp_freshdesk_tags"
  type             = "SecureString"
  value_wo         = var.idp_freshdesk_tags
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_notify_api_key" {
  name             = "idp_notify_api_key"
  type             = "SecureString"
  value_wo         = var.idp_notify_api_key
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_ssm_parameter" "idp_notify_template_id" {
  name             = "idp_notify_template_id"
  type             = "SecureString"
  value_wo         = var.idp_notify_template_id
  value_wo_version = 1
  tags             = local.core_tags

  lifecycle {
    prevent_destroy = true
  }
}