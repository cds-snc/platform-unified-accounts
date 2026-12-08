resource "aws_acm_certificate" "maintenance" {
  provider = aws.us-east-1

  domain_name       = var.domain
  validation_method = "DNS"
  key_algorithm     = "EC_secp384r1"

  tags = local.common_tags

  lifecycle {
    create_before_destroy = true
  }
}

resource "aws_acm_certificate_validation" "maintenance" {
  provider = aws.us-east-1

  certificate_arn         = aws_acm_certificate.maintenance.arn
  validation_record_fqdns = [aws_route53_record.idp_validation[var.domain].fqdn]
}

resource "aws_cloudfront_function" "maintenance" {
  name    = "idp-maintenance-${var.env}"
  runtime = "cloudfront-js-2.0"
  publish = true
  comment = "Return the maintenance page for every path and HTTP method"
  code = templatefile("${path.module}/maintenance/response.js.tftpl", {
    page = replace(file("${path.module}/maintenance/index.html"), "/\\n[ \\t]*/", " ") # Reduce page size to stay below CloudFront 10kb page limit
  })
}

data "aws_cloudfront_cache_policy" "caching_disabled" {
  name = "Managed-CachingDisabled"
}

#trivy:ignore:AWS-0010:Logging not required for maintenance distribution
#trivy:ignore:AWS-0011:WAF not required for maintenance distribution
resource "aws_cloudfront_distribution" "maintenance" {
  enabled         = true
  is_ipv6_enabled = false
  comment         = "IdP maintenance failover"
  aliases         = [var.domain]
  http_version    = "http2and3"
  price_class     = "PriceClass_100"

  # CloudFront requires an origin, but the viewer-request function always
  # responds at the edge, including when the ALB is completely unavailable.
  origin {
    origin_id   = "idp"
    domain_name = aws_lb.idp.dns_name

    custom_origin_config {
      http_port              = 80
      https_port             = 443
      origin_protocol_policy = "https-only"
      origin_ssl_protocols   = ["TLSv1.2"]
    }
  }

  default_cache_behavior {
    target_origin_id       = "idp"
    viewer_protocol_policy = "redirect-to-https"
    allowed_methods        = ["GET", "HEAD", "OPTIONS", "PUT", "POST", "PATCH", "DELETE"]
    cached_methods         = ["GET", "HEAD"]
    cache_policy_id        = data.aws_cloudfront_cache_policy.caching_disabled.id

    function_association {
      event_type   = "viewer-request"
      function_arn = aws_cloudfront_function.maintenance.arn
    }
  }

  restrictions {
    geo_restriction {
      restriction_type = "none"
    }
  }

  viewer_certificate {
    acm_certificate_arn      = aws_acm_certificate_validation.maintenance.certificate_arn
    minimum_protocol_version = "TLSv1.3_2025"
    ssl_support_method       = "sni-only"
  }

  tags = local.core_tags
}
