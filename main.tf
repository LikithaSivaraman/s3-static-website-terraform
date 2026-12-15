#Bucket name Creation
resource "aws_s3_bucket" "bucket-SW-practise" {
  bucket = var.bucket-name

  tags = {
    Name        = var.bucket-name
    Environment = "Dev"
  }
}
#Blocking public access
resource "aws_s3_bucket_public_access_block" "block-public" {
  bucket = aws_s3_bucket.bucket-SW-practise.id

  block_public_acls       = true
  block_public_policy     = true
  ignore_public_acls      = true
  restrict_public_buckets = true
}
#Create aws cloudfront oac
resource "aws_cloudfront_origin_access_control" "OAC" {
  name                              = "cloudfront-s3-oac"
  description                       = "managed by terraform"
  origin_access_control_origin_type = "s3"
  signing_behavior                  = "always"
  signing_protocol                  = "sigv4"
}
#creating aws_cloudfront distribution
resource "aws_cloudfront_distribution" "s3_distribution" {
  origin {
    domain_name              = aws_s3_bucket.bucket-SW-practise.bucket_regional_domain_name
    origin_access_control_id = aws_cloudfront_origin_access_control.OAC.id
    origin_id                = "my-s3-origin"
  }

  enabled             = true
  is_ipv6_enabled     = true
  comment             = "Static website hosting"
  default_root_object = "index.html"

  

   default_cache_behavior {
    min_ttl                = 0
    default_ttl            = 0
    max_ttl                = 0
    viewer_protocol_policy = "redirect-to-https"

    allowed_methods  = ["GET", "HEAD", "OPTIONS"]
    cached_methods   = ["GET", "HEAD"]
    target_origin_id = "my-s3-origin"

    forwarded_values {
      query_string = false
      cookies {
        forward = "none"
      }
    }
  }

  restrictions {
    geo_restriction {
      locations        = []
      restriction_type = "none"
    }
  }

  viewer_certificate {
    cloudfront_default_certificate = true
  }
  tags = {
    Name = var.distribution-name
  }
}

# bucket policy
resource "aws_s3_bucket_policy" "allow_cf" {
  bucket = aws_s3_bucket.bucket-SW-practise.id
  policy = data.aws_iam_policy_document.allow_access_from_another_account.json
}

data "aws_iam_policy_document" "allow_access_from_another_account" {
  statement {
    principals {
      type        = "Service"
      identifiers = ["cloudfront.amazonaws.com"]
    }

    actions = [
      "s3:GetObject"
    ]
    resources = ["${aws_s3_bucket.bucket-SW-practise.arn}/*"]
    condition {
      test     = "StringEquals"
      variable = "AWS:SourceArn"
      values   = ["${aws_cloudfront_distribution.s3_distribution.arn}"]
    }

      }
}
#Upload objects
resource "aws_s3_object" "object" {
  bucket = aws_s3_bucket.bucket-SW-practise.id
  for_each = toset(var.object_names)
  key    = each.value
  source = "${path.module}/${each.value}"

  # The filemd5() function is available in Terraform 0.11.12 and later
  # For Terraform 0.11.11 and earlier, use the md5() function and the file() function:
  # etag = "${md5(file("path/to/file"))}"
  etag = filemd5("${path.module}/${each.value}")
  content_type = "text/html"
}
