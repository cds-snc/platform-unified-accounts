resource "aws_route53_zone" "idp" {
  name = var.domain
  tags = local.common_tags

  lifecycle {
    prevent_destroy = true
  }
}

resource "aws_route53_record" "idp_A" {
  zone_id        = aws_route53_zone.idp.zone_id
  name           = var.domain
  type           = "A"
  set_identifier = "idp-primary"

  failover_routing_policy {
    type = "PRIMARY"
  }

  alias {
    name                   = aws_lb.idp.dns_name
    zone_id                = aws_lb.idp.zone_id
    evaluate_target_health = true
  }
}

resource "aws_route53_record" "idp_maintenance_A" {
  zone_id        = aws_route53_zone.idp.zone_id
  name           = var.domain
  type           = "A"
  set_identifier = "idp-maintenance"

  failover_routing_policy {
    type = "SECONDARY"
  }

  alias {
    name                   = aws_cloudfront_distribution.maintenance.domain_name
    zone_id                = aws_cloudfront_distribution.maintenance.hosted_zone_id
    evaluate_target_health = false
  }

  # Convert the existing simple record before adding a second record of its type.
  depends_on = [aws_route53_record.idp_A]
}

resource "aws_route53_record" "idp_internal_A" {
  zone_id = aws_route53_zone.idp.zone_id
  name    = "idp.${var.domain}"
  type    = "A"

  alias {
    name                   = aws_lb.idp_internal.dns_name
    zone_id                = aws_lb.idp_internal.zone_id
    evaluate_target_health = true
  }
}

# SES verification
resource "aws_route53_record" "idp_verification_TXT" {
  count   = var.enable_ses ? 1 : 0
  zone_id = aws_route53_zone.idp.zone_id
  name    = "_amazonses.${aws_ses_domain_identity.idp[0].id}"
  type    = "TXT"
  ttl     = "600"
  records = [aws_ses_domain_identity.idp[0].verification_token]
}

# Email sending
resource "aws_route53_record" "idp_spf_TXT" {
  count   = var.enable_ses ? 1 : 0
  zone_id = aws_route53_zone.idp.zone_id
  name    = var.domain
  type    = "TXT"
  ttl     = "300"
  records = [
    "v=spf1 include:amazonses.com -all"
  ]
}

resource "aws_route53_record" "idp_dkim_CNAME" {
  count   = var.enable_ses ? 3 : 0
  zone_id = aws_route53_zone.idp.zone_id
  name    = "${element(aws_ses_domain_dkim.idp[0].dkim_tokens, count.index)}._domainkey.${var.domain}"
  type    = "CNAME"
  ttl     = "300"
  records = [
    "${element(aws_ses_domain_dkim.idp[0].dkim_tokens, count.index)}.dkim.amazonses.com",
  ]
}

resource "aws_route53_record" "idp_dmarc_TXT" {
  count   = var.enable_ses ? 1 : 0
  zone_id = aws_route53_zone.idp.zone_id
  name    = "_dmarc.${var.domain}"
  type    = "TXT"
  ttl     = "300"
  records = [
    "v=DMARC1; p=reject; sp=reject; pct=100; rua=mailto:CDS.SECURITY-SECURITE.SNC@servicecanada.gc.ca"
  ]
}

locals {
  allowed_all_domains = [
    "${var.domain}.",
    "idp.${var.domain}.",
    "*.amazonaws.com.",
    "api.notification.canada.ca.",
    "*.hcaptcha.com.",
    "idp.ecs.local."
  ]
  allowed_env_domains = {
    staging    = ["session.canada.ca."]
    production = ["cds-snc.freshdesk.com."]
  }
}

module "resolver_dns" {
  source            = "github.com/cds-snc/terraform-modules//resolver_dns?ref=v14.0.1"
  vpc_id            = module.idp_vpc.vpc_id
  firewall_enabled  = true
  allowed_domains   = concat(local.allowed_all_domains, local.allowed_env_domains[var.env])
  billing_tag_value = var.billing_tag_value
}

#
# Route53 DNSSEC for auth.cdssandbox.xyz
# 
resource "aws_route53_key_signing_key" "idp" {
  provider = aws.us-east-1

  count                      = var.env == "staging" ? 1 : 0
  name                       = "auth-cdssandbox-xyz-ksk"
  hosted_zone_id             = aws_route53_zone.idp.zone_id
  key_management_service_arn = aws_kms_key.dnssec[0].arn
}

resource "aws_route53_hosted_zone_dnssec" "idp" {
  provider = aws.us-east-1

  count          = var.env == "staging" ? 1 : 0
  hosted_zone_id = aws_route53_key_signing_key.idp[0].hosted_zone_id
}

resource "aws_route53_zone" "idp_private" {
  name = "idp.${var.domain}"

  vpc {
    vpc_id = module.idp_vpc.vpc_id
  }

  tags = local.common_tags
}

resource "aws_route53_record" "idp_private_A" {
  zone_id = aws_route53_zone.idp_private.zone_id
  name    = "idp.${var.domain}"
  type    = "A"

  alias {
    name                   = aws_lb.idp_internal.dns_name
    zone_id                = aws_lb.idp_internal.zone_id
    evaluate_target_health = true
  }
}

#
# Health check for the public IdP endpoint
#
resource "aws_route53_health_check" "idp" {
  fqdn              = var.domain
  port              = 443
  type              = "HTTPS"
  resource_path     = "/healthy"
  failure_threshold = 3
  request_interval  = 30
  regions           = local.route53_health_check_regions

  tags = merge(local.common_tags, {
    Name = "idp-${var.env}"
  })
}
