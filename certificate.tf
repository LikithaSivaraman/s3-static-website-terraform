# Certificate creation with domain name
resource "aws_acm_certificate" "cert" {
  domain_name       = var.domain-name
  validation_method = "DNS"
  provider = aws.east_default

  tags = {
    Environment = "Dev"
  }

  lifecycle {
    create_before_destroy = true
  }
}
# acm certificate validation
resource "aws_acm_certificate_validation" "example" {
  certificate_arn         = aws_acm_certificate.cert.arn
  validation_record_fqdns = [for record in aws_route53_record.example : record.fqdn]
  provider = aws.east_default
}
