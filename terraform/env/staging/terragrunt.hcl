terraform {
  source = "../..//aws"
}

inputs = {
  enable_waf_geo_restriction = true

  github_runner_group_id = "8"

  idp_cluster_capacity_provider = "FARGATE_SPOT"
  idp_database                  = "idp"
  idp_database_instance_count   = 1
  idp_database_min_acu          = 0
  idp_database_max_acu          = 10

  idp_event_exporter_anomaly_thresholds = {
    "user.human.added"                 = 100
    "user.human.email.verified"        = 100
    "user.human.password.changed"      = 100
    "user.human.mfa.u2f.token.added"   = 100
    "user.human.mfa.u2f.token.removed" = 100
    "user.human.mfa.otp.added"         = 100
    "user.human.mfa.otp.removed"       = 100
    "user.machine.added"               = 5
    "user.machine.key.added"           = 5
    "user.machine.key.removed"         = 5
    "user.pat.added"                   = 5
    "user.pat.removed"                 = 5
  }

  idp_login_gtm_id             = "GTM-TWP24W7B"
  idp_login_task_cpu           = 1024
  idp_login_task_memory        = 2048
  idp_login_task_desired_count = 1
  idp_login_task_min_capacity  = 1
  idp_login_task_max_capacity  = 4
  idp_task_cpu                 = 2048
  idp_task_memory              = 4096
  idp_task_desired_count       = 1
  idp_task_min_capacity        = 1
  idp_task_max_capacity        = 4

  enable_efs = false
  enable_ses = false

  # Values managed in the AWS console (SSM Parameter Store)
  idp_admin_password               = "MANAGED_IN_CONSOLE"
  idp_admin_username               = "MANAGED_IN_CONSOLE"
  idp_cleanup_users_key_json       = "MANAGED_IN_CONSOLE"
  idp_database_admin_password      = "MANAGED_IN_CONSOLE"
  idp_database_admin_username      = "MANAGED_IN_CONSOLE"
  idp_database_password            = "MANAGED_IN_CONSOLE"
  idp_database_username            = "MANAGED_IN_CONSOLE"
  idp_event_exporter_key_json      = "MANAGED_IN_CONSOLE"
  idp_freshdesk_api_key            = "MANAGED_IN_CONSOLE"
  idp_freshdesk_api_url            = "MANAGED_IN_CONSOLE"
  idp_freshdesk_group_id           = "MANAGED_IN_CONSOLE"
  idp_freshdesk_product_id         = "MANAGED_IN_CONSOLE"
  idp_freshdesk_tags               = "MANAGED_IN_CONSOLE"
  idp_hcaptcha_secret              = "MANAGED_IN_CONSOLE"
  idp_hcaptcha_site_key            = "MANAGED_IN_CONSOLE"
  idp_load_test_client_id          = "MANAGED_IN_CONSOLE"
  idp_load_test_password           = "MANAGED_IN_CONSOLE"
  idp_load_test_totp_secret        = "MANAGED_IN_CONSOLE"
  idp_load_test_username           = "MANAGED_IN_CONSOLE"
  idp_loginclient_machine_username = "MANAGED_IN_CONSOLE"
  idp_loginclient_pat              = "MANAGED_IN_CONSOLE"
  idp_notify_api_key               = "MANAGED_IN_CONSOLE"
  idp_notify_template_id           = "MANAGED_IN_CONSOLE"
  idp_password_reset_secret        = "MANAGED_IN_CONSOLE"
  idp_secret_key                   = "MANAGED_IN_CONSOLE"
  idp_session_cookie_secret        = "MANAGED_IN_CONSOLE"
  idp_zitadel_org                  = "MANAGED_IN_CONSOLE"
}

include {
  path = find_in_parent_folders("root.hcl")
}
