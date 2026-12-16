locals {
  excluded_bot_control_rules = [
    "CategoryHttpLibrary",       # Blocks OIDC auth flow
    "SignalAutomatedBrowser",    # Block integration tests
    "SignalNonBrowserUserAgent", # Blocks API access
  ]

  # CommonRuleSet rules that are set to count, then blocked by a label match
  # rule for every path except those listed.
  ssrf_query_arguments_rule = {
    label    = "awswaf:managed:aws:core-rule-set:EC2MetaDataSSRF_QueryArguments"
    priority = 121
    paths    = [ # OIDC login
      "/oauth/v2/authorize", 
      "/oauth/v2/token", 
      "/oauth/v2/keys", 
      "/oidc/v1/userinfo"
    ]
  }
  ssrf_body_rule = {
    label    = "awswaf:managed:aws:core-rule-set:EC2MetaDataSSRF_Body"
    priority = 122
    paths = [ # OIDC app creation
      "/zitadel.management.v1.ManagementService/AddOIDCApp",
      "/zitadel.management.v1.ManagementService/UpdateOIDCAppConfig",
    ]
  }
  scoped_common_rules = {
    EC2MetaDataSSRF_QUERYARGUMENTS = local.ssrf_query_arguments_rule
  }
  scoped_common_rules_internal = {
    EC2MetaDataSSRF_QUERYARGUMENTS = local.ssrf_query_arguments_rule
    EC2MetaDataSSRF_BODY           = local.ssrf_body_rule
  }

  rate_limit_rules = [
    {
      name         = "AllRequests"
      limit        = 1000
      capacity_acu = 34 # 2 rules x 2 base + 30 JA4 key
    },
    {
      name         = "AllRequestsMutating"
      limit        = 500
      capacity_acu = 60 # 2 rules x (2 base + 13 method regex) + 30 JA4 key
      method_regex = "^(delete|patch|post|put)$"
    },
    {
      name         = "AllRequestsInternal"
      limit        = 4000
      capacity_acu = 34 # 2 rules x 2 base + 30 JA4 key
      internal     = true
    },
    {
      name         = "AllRequestsInternalMutating"
      limit        = 2000
      capacity_acu = 60 # 2 rules x (2 base + 13 method regex) + 30 JA4 key
      internal     = true
      method_regex = "^(delete|patch|post|put)$"
    },
    {
      name         = "AccountRequests"
      limit        = 200
      capacity_acu = 264 # 2 rules x (2 base + 30 IP/JA4 key + 40 uri_path key + 12 POST match + 4 paths x 12)
      paths        = ["/", "/otp/time-based", "/register/password", "/register/verify"]
    },
    {
      name         = "EmailRequests"
      limit        = 10
      capacity_acu = 240 # 2 rules x (2 base + 30 IP/JA4 key + 40 uri_path key + 12 POST match + 3 paths x 12)
      paths        = ["/contact-us", "/password/reset", "/password/reset/sent"]
    },
  ]

  rate_limits = {
    for index, rule in local.rate_limit_rules : rule.name => merge(
      {
        method_regex = null
        paths        = null
        internal     = false
      },
      rule,
      { index = index }
    )
  }
}

resource "aws_wafv2_rule_group" "rate_limit" {
  for_each = local.rate_limits

  name_prefix = "${each.key}-"
  scope       = "REGIONAL"

  capacity = each.value.capacity_acu

  lifecycle {
    create_before_destroy = true
  }

  rule {
    name     = "${each.key}IP"
    priority = 1

    action {
      block {}
    }

    statement {
      rate_based_statement {
        limit              = each.value.limit
        aggregate_key_type = each.value.paths != null ? "CUSTOM_KEYS" : "IP"

        dynamic "custom_key" {
          for_each = each.value.paths != null ? [true] : []
          content {
            ip {}
          }
        }

        dynamic "custom_key" {
          for_each = each.value.paths != null ? [true] : []
          content {
            uri_path {
              text_transformation {
                priority = 0
                type     = "LOWERCASE"
              }
            }
          }
        }

        dynamic "scope_down_statement" {
          for_each = each.value.method_regex != null ? [each.value.method_regex] : []
          content {
            regex_match_statement {
              field_to_match {
                method {}
              }
              regex_string = scope_down_statement.value
              text_transformation {
                priority = 1
                type     = "LOWERCASE"
              }
            }
          }
        }

        dynamic "scope_down_statement" {
          for_each = each.value.paths != null ? [each.value.paths] : []
          content {
            and_statement {
              statement {
                byte_match_statement {
                  field_to_match {
                    method {}
                  }
                  positional_constraint = "EXACTLY"
                  search_string         = "post"
                  text_transformation {
                    priority = 1
                    type     = "LOWERCASE"
                  }
                }
              }
              statement {
                or_statement {
                  dynamic "statement" {
                    for_each = scope_down_statement.value
                    content {
                      byte_match_statement {
                        field_to_match {
                          uri_path {}
                        }
                        positional_constraint = "EXACTLY"
                        search_string         = statement.value
                        text_transformation {
                          priority = 1
                          type     = "LOWERCASE"
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "${each.key}IP"
      sampled_requests_enabled   = true
    }
  }

  rule {
    name     = "${each.key}JA4"
    priority = 2

    action {
      block {}
    }

    statement {
      rate_based_statement {
        limit              = each.value.limit
        aggregate_key_type = "CUSTOM_KEYS"

        custom_key {
          ja4_fingerprint {
            fallback_behavior = "NO_MATCH"
          }
        }

        dynamic "custom_key" {
          for_each = each.value.paths != null ? [true] : []
          content {
            uri_path {
              text_transformation {
                priority = 0
                type     = "LOWERCASE"
              }
            }
          }
        }

        dynamic "scope_down_statement" {
          for_each = each.value.method_regex != null ? [each.value.method_regex] : []
          content {
            regex_match_statement {
              field_to_match {
                method {}
              }
              regex_string = scope_down_statement.value
              text_transformation {
                priority = 1
                type     = "LOWERCASE"
              }
            }
          }
        }

        dynamic "scope_down_statement" {
          for_each = each.value.paths != null ? [each.value.paths] : []
          content {
            and_statement {
              statement {
                byte_match_statement {
                  field_to_match {
                    method {}
                  }
                  positional_constraint = "EXACTLY"
                  search_string         = "post"
                  text_transformation {
                    priority = 1
                    type     = "LOWERCASE"
                  }
                }
              }
              statement {
                or_statement {
                  dynamic "statement" {
                    for_each = scope_down_statement.value
                    content {
                      byte_match_statement {
                        field_to_match {
                          uri_path {}
                        }
                        positional_constraint = "EXACTLY"
                        search_string         = statement.value
                        text_transformation {
                          priority = 1
                          type     = "LOWERCASE"
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "${each.key}JA4"
      sampled_requests_enabled   = true
    }

  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = each.key
    sampled_requests_enabled   = true
  }
}

resource "aws_wafv2_web_acl" "idp" {
  name  = "idp"
  scope = "REGIONAL"

  default_action {
    block {}
  }

  rule {
    name     = "BlockLargeRequests"
    priority = 10

    action {
      block {}
    }

    statement {
      or_statement {
        statement {
          size_constraint_statement {
            field_to_match {
              body {
                oversize_handling = "MATCH"
              }
            }
            comparison_operator = "GT"
            size                = 8192
            text_transformation {
              priority = 0
              type     = "NONE"
            }
          }
        }
        statement {
          size_constraint_statement {
            field_to_match {
              cookies {
                match_pattern {
                  all {}
                }
                match_scope       = "ALL"
                oversize_handling = "MATCH"
              }
            }
            comparison_operator = "GT"
            size                = 8192
            text_transformation {
              priority = 0
              type     = "NONE"
            }
          }
        }
        statement {
          size_constraint_statement {
            field_to_match {
              headers {
                match_pattern {
                  all {}
                }
                match_scope       = "ALL"
                oversize_handling = "MATCH"
              }
            }
            comparison_operator = "GT"
            size                = 8192
            text_transformation {
              priority = 0
              type     = "NONE"
            }
          }
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "BlockLargeRequests"
      sampled_requests_enabled   = true
    }
  }

  rule {
    name     = "CanadaOnlyGeoRestriction"
    priority = 30

    action {
      dynamic "block" {
        for_each = var.enable_waf_geo_restriction == true ? [""] : []
        content {}
      }

      dynamic "count" {
        for_each = var.enable_waf_geo_restriction == false ? [""] : []
        content {}
      }
    }

    statement {
      and_statement {
        statement {
          not_statement {
            statement {
              geo_match_statement {
                country_codes = ["CA"]
              }
            }
          }
        }
        statement {
          not_statement {
            statement {
              ip_set_reference_statement {
                arn = aws_wafv2_ip_set.route53_health_checks.arn
              }
            }
          }
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "CanadaOnlyGeoRestriction"
      sampled_requests_enabled   = true
    }
  }

  rule {
    name     = "AWSManagedRulesAmazonIpReputationList"
    priority = 40

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesAmazonIpReputationList"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedRulesAmazonIpReputationList"
      sampled_requests_enabled   = true
    }
  }

  # Add non-internal rate limit rule groups
  dynamic "rule" {
    for_each = {
      for name, rate_limit in local.rate_limits : name => rate_limit
      if !rate_limit.internal
    }

    content {
      name     = rule.key
      priority = 50 + rule.value.index

      override_action {
        none {}
      }

      statement {
        rule_group_reference_statement {
          arn = aws_wafv2_rule_group.rate_limit[rule.key].arn
        }
      }

      visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name                = rule.key
        sampled_requests_enabled   = true
      }
    }
  }

  rule {
    name     = "ContactUsPostBlockOversizedBody"
    priority = 80

    action {
      block {}
    }
    statement {
      and_statement {
        statement {
          byte_match_statement {
            field_to_match {
              method {}
            }
            positional_constraint = "EXACTLY"
            search_string         = "post"
            text_transformation {
              priority = 1
              type     = "LOWERCASE"
            }
          }
        }
        statement {
          byte_match_statement {
            field_to_match {
              uri_path {}
            }
            positional_constraint = "CONTAINS"
            search_string         = "/contact-us"
            text_transformation {
              priority = 1
              type     = "LOWERCASE"
            }
          }
        }
        statement {
          size_constraint_statement {
            field_to_match {
              body {
                oversize_handling = "MATCH"
              }
            }
            comparison_operator = "GT"
            size                = 4096
            text_transformation {
              priority = 0
              type     = "NONE"
            }
          }
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "ContactUsPostBlockOversizedBody"
      sampled_requests_enabled   = true
    }
  }

  rule {
    name     = "AWSManagedRulesAntiDDoSRuleSet"
    priority = 90

    override_action {
      none {}
    }
    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesAntiDDoSRuleSet"
        vendor_name = "AWS"

        managed_rule_group_configs {
          aws_managed_rules_anti_ddos_rule_set {
            client_side_action_config {
              challenge {
                sensitivity     = "HIGH"
                usage_of_action = "ENABLED"
                exempt_uri_regular_expression {
                  regex_string = "/api/|.(acc|avi|css|gif|jpe?g|js|pdf|png|tiff?|ttf|webm|webp|woff2?)$"
                }
              }
            }
          }
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedRulesAntiDDoSRuleSet"
      sampled_requests_enabled   = true
    }
  }

  rule {
    name     = "AWSManagedRulesKnownBadInputsRuleSet"
    priority = 100

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesKnownBadInputsRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedRulesKnownBadInputsRuleSet"
      sampled_requests_enabled   = true
    }
  }

  rule {
    name     = "AWSManagedRulesLinuxRuleSet"
    priority = 110

    override_action {
      none {}
    }
    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesLinuxRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedRulesLinuxRuleSet"
      sampled_requests_enabled   = true
    }
  }

  rule {
    name     = "AWSManagedRulesCommonRuleSet"
    priority = 120

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"

        dynamic "rule_action_override" {
          for_each = local.scoped_common_rules
          content {
            name = rule_action_override.key
            action_to_use {
              count {}
            }
          }
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedRulesCommonRuleSet"
      sampled_requests_enabled   = true
    }
  }

  dynamic "rule" {
    for_each = local.scoped_common_rules
    content {
      name     = "Block${rule.key}"
      priority = rule.value.priority

      action {
        block {}
      }

      statement {
        and_statement {
          statement {
            label_match_statement {
              scope = "LABEL"
              key   = rule.value.label
            }
          }
          statement {
            not_statement {
              statement {
                or_statement {
                  dynamic "statement" {
                    for_each = rule.value.paths
                    content {
                      byte_match_statement {
                        field_to_match {
                          uri_path {}
                        }
                        positional_constraint = "EXACTLY"
                        search_string         = statement.value
                        text_transformation {
                          priority = 0
                          type     = "NONE"
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }

      visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name                = "Block${rule.key}"
        sampled_requests_enabled   = true
      }
    }
  }

  rule {
    name     = "AWSManagedRulesBotControlRuleSet"
    priority = 130

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesBotControlRuleSet"
        vendor_name = "AWS"
        managed_rule_group_configs {
          aws_managed_rules_bot_control_rule_set {
            enable_machine_learning = false
            inspection_level        = "COMMON"
          }
        }

        dynamic "rule_action_override" {
          for_each = local.excluded_bot_control_rules
          content {
            name = rule_action_override.value
            action_to_use {
              count {}
            }
          }
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedRulesBotControlRuleSet"
      sampled_requests_enabled   = true
    }
  }
  #
  # Allow actions must be last in the rule list as they are terminating rules and
  # will prevent any subsequent rules from being evaluated.
  #
  rule {
    name     = "ValidHost"
    priority = 140

    action {
      allow {}
    }

    statement {
      byte_match_statement {
        field_to_match {
          single_header {
            name = "host"
          }
        }
        text_transformation {
          priority = 1
          type     = "COMPRESS_WHITE_SPACE"
        }
        text_transformation {
          priority = 2
          type     = "LOWERCASE"
        }
        positional_constraint = "EXACTLY"
        search_string         = var.domain
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "ValidHost"
      sampled_requests_enabled   = true
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "idp"
    sampled_requests_enabled   = true
  }

  tags = local.core_tags
}

resource "aws_wafv2_web_acl" "idp_internal" {
  name  = "idp_internal"
  scope = "REGIONAL"

  default_action {
    block {}
  }

  rule {
    name     = "BlockLargeRequests"
    priority = 10

    action {
      block {}
    }

    statement {
      or_statement {
        statement {
          size_constraint_statement {
            field_to_match {
              body {
                oversize_handling = "MATCH"
              }
            }
            comparison_operator = "GT"
            size                = 8192
            text_transformation {
              priority = 0
              type     = "NONE"
            }
          }
        }
        statement {
          size_constraint_statement {
            field_to_match {
              cookies {
                match_pattern {
                  all {}
                }
                match_scope       = "ALL"
                oversize_handling = "MATCH"
              }
            }
            comparison_operator = "GT"
            size                = 8192
            text_transformation {
              priority = 0
              type     = "NONE"
            }
          }
        }
        statement {
          size_constraint_statement {
            field_to_match {
              headers {
                match_pattern {
                  all {}
                }
                match_scope       = "ALL"
                oversize_handling = "MATCH"
              }
            }
            comparison_operator = "GT"
            size                = 8192
            text_transformation {
              priority = 0
              type     = "NONE"
            }
          }
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "BlockLargeRequests"
      sampled_requests_enabled   = true
    }
  }

  rule {
    name     = "AWSManagedRulesAmazonIpReputationList"
    priority = 40

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesAmazonIpReputationList"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedRulesAmazonIpReputationList"
      sampled_requests_enabled   = true
    }
  }

  # Add internal rate limit rule groups
  dynamic "rule" {
    for_each = {
      for name, rate_limit in local.rate_limits : name => rate_limit
      if rate_limit.internal
    }

    content {
      name     = rule.key
      priority = 50 + rule.value.index

      override_action {
        none {}
      }

      statement {
        rule_group_reference_statement {
          arn = aws_wafv2_rule_group.rate_limit[rule.key].arn
        }
      }

      visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name                = rule.key
        sampled_requests_enabled   = true
      }
    }
  }

  rule {
    name     = "AWSManagedRulesAntiDDoSRuleSet"
    priority = 90

    override_action {
      none {}
    }
    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesAntiDDoSRuleSet"
        vendor_name = "AWS"

        managed_rule_group_configs {
          aws_managed_rules_anti_ddos_rule_set {
            client_side_action_config {
              challenge {
                sensitivity     = "HIGH"
                usage_of_action = "ENABLED"
                exempt_uri_regular_expression {
                  regex_string = "/api/|.(acc|avi|css|gif|jpe?g|js|pdf|png|tiff?|ttf|webm|webp|woff2?)$"
                }
              }
            }
          }
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedRulesAntiDDoSRuleSet"
      sampled_requests_enabled   = true
    }
  }

  rule {
    name     = "AWSManagedRulesKnownBadInputsRuleSet"
    priority = 100

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesKnownBadInputsRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedRulesKnownBadInputsRuleSet"
      sampled_requests_enabled   = true
    }
  }

  rule {
    name     = "AWSManagedRulesLinuxRuleSet"
    priority = 110

    override_action {
      none {}
    }
    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesLinuxRuleSet"
        vendor_name = "AWS"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedRulesLinuxRuleSet"
      sampled_requests_enabled   = true
    }
  }

  rule {
    name     = "AWSManagedRulesCommonRuleSet"
    priority = 120

    override_action {
      none {}
    }

    statement {
      managed_rule_group_statement {
        name        = "AWSManagedRulesCommonRuleSet"
        vendor_name = "AWS"

        dynamic "rule_action_override" {
          for_each = local.scoped_common_rules_internal
          content {
            name = rule_action_override.key
            action_to_use {
              count {}
            }
          }
        }
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "AWSManagedRulesCommonRuleSet"
      sampled_requests_enabled   = true
    }
  }

  dynamic "rule" {
    for_each = local.scoped_common_rules_internal
    content {
      name     = "Block${rule.key}"
      priority = rule.value.priority

      action {
        block {}
      }

      statement {
        and_statement {
          statement {
            label_match_statement {
              scope = "LABEL"
              key   = rule.value.label
            }
          }
          statement {
            not_statement {
              statement {
                or_statement {
                  dynamic "statement" {
                    for_each = rule.value.paths
                    content {
                      byte_match_statement {
                        field_to_match {
                          uri_path {}
                        }
                        positional_constraint = "EXACTLY"
                        search_string         = statement.value
                        text_transformation {
                          priority = 0
                          type     = "NONE"
                        }
                      }
                    }
                  }
                }
              }
            }
          }
        }
      }

      visibility_config {
        cloudwatch_metrics_enabled = true
        metric_name                = "Block${rule.key}"
        sampled_requests_enabled   = true
      }
    }
  }
  #
  # Allow actions must be last in the rule list as they are terminating rules and
  # will prevent any subsequent rules from being evaluated.
  #
  rule {
    name     = "ValidHost"
    priority = 140

    action {
      allow {}
    }

    statement {
      regex_match_statement {
        field_to_match {
          single_header {
            name = "host"
          }
        }
        text_transformation {
          priority = 1
          type     = "COMPRESS_WHITE_SPACE"
        }
        text_transformation {
          priority = 2
          type     = "LOWERCASE"
        }
        regex_string = "^(idp\\.)?${replace(var.domain, ".", "\\.")}$"
      }
    }

    visibility_config {
      cloudwatch_metrics_enabled = true
      metric_name                = "ValidHost"
      sampled_requests_enabled   = true
    }
  }

  visibility_config {
    cloudwatch_metrics_enabled = true
    metric_name                = "idp"
    sampled_requests_enabled   = true
  }

  tags = local.core_tags
}


resource "aws_wafv2_web_acl_association" "idp" {
  resource_arn = aws_lb.idp.arn
  web_acl_arn  = aws_wafv2_web_acl.idp.arn
}

resource "aws_wafv2_web_acl_association" "idp_internal" {
  resource_arn = aws_lb.idp_internal.arn
  web_acl_arn  = aws_wafv2_web_acl.idp_internal.arn
}

#
# WAF logging
#
resource "aws_wafv2_web_acl_logging_configuration" "idp_waf_logs" {
  log_destination_configs = [aws_kinesis_firehose_delivery_stream.idp_waf_logs.arn]
  resource_arn            = aws_wafv2_web_acl.idp.arn

  redacted_fields {
    single_header {
      name = "authorization"
    }
  }
}

resource "aws_kinesis_firehose_delivery_stream" "idp_waf_logs" {
  name        = "aws-waf-logs-idp"
  destination = "extended_s3"

  server_side_encryption {
    enabled = true
  }

  extended_s3_configuration {
    role_arn           = aws_iam_role.idp_waf_logs.arn
    prefix             = "waf_acl_logs/AWSLogs/${var.account_id}/"
    bucket_arn         = local.cbs_satellite_bucket_arn
    compression_format = "GZIP"
  }
}

resource "aws_wafv2_web_acl_logging_configuration" "idp_internal_waf_logs" {
  log_destination_configs = [aws_kinesis_firehose_delivery_stream.idp_internal_waf_logs.arn]
  resource_arn            = aws_wafv2_web_acl.idp_internal.arn

  redacted_fields {
    single_header {
      name = "authorization"
    }
  }

  redacted_fields {
    single_header {
      name = "cookie"
    }
  }
}


resource "aws_kinesis_firehose_delivery_stream" "idp_internal_waf_logs" {
  name        = "aws-waf-logs-idp-internal"
  destination = "extended_s3"

  server_side_encryption {
    enabled = true
  }

  extended_s3_configuration {
    role_arn           = aws_iam_role.idp_waf_logs.arn
    prefix             = "waf_acl_internal_logs/AWSLogs/${var.account_id}/"
    bucket_arn         = local.cbs_satellite_bucket_arn
    compression_format = "GZIP"
  }
}


#
# WAF logging IAM role
#
resource "aws_iam_role" "idp_waf_logs" {
  name               = "idp-waf-logs"
  assume_role_policy = data.aws_iam_policy_document.idp_waf_logs_assume.json
  tags               = local.core_tags
}

resource "aws_iam_role_policy" "idp_waf_logs" {
  name   = "idp-waf-logs"
  role   = aws_iam_role.idp_waf_logs.id
  policy = data.aws_iam_policy_document.idp_waf_logs.json
}

data "aws_iam_policy_document" "idp_waf_logs_assume" {
  statement {
    actions = ["sts:AssumeRole"]
    principals {
      type        = "Service"
      identifiers = ["firehose.amazonaws.com"]
    }
  }
}

data "aws_iam_policy_document" "idp_waf_logs" {
  statement {
    effect = "Allow"
    actions = [
      "s3:AbortMultipartUpload",
      "s3:GetBucketLocation",
      "s3:GetObject",
      "s3:ListBucket",
      "s3:ListBucketMultipartUploads",
      "s3:PutObject"
    ]
    resources = [
      local.cbs_satellite_bucket_arn,
      "${local.cbs_satellite_bucket_arn}/*"
    ]
  }

  statement {
    effect = "Allow"
    actions = [
      "iam:CreateServiceLinkedRole"
    ]
    resources = [
      "arn:aws:iam::*:role/aws-service-role/wafv2.amazonaws.com/AWSServiceRoleForWAFV2Logging"
    ]
  }
}

# Used to allow Route53 health checks through the WAF geo restriction
data "aws_ip_ranges" "route53_health_checks" {
  services = ["route53_healthchecks"]
  regions  = concat(local.route53_health_check_regions, ["GLOBAL"])
}

resource "aws_wafv2_ip_set" "route53_health_checks" {
  name               = "route53-health-checks"
  scope              = "REGIONAL"
  ip_address_version = "IPV4"
  addresses          = data.aws_ip_ranges.route53_health_checks.cidr_blocks

  tags = local.core_tags
}