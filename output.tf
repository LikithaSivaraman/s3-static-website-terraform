output "Bucket-name" {
    value = aws_s3_bucket.bucket-SW-practise.bucket
}
output "Distribution-ID" {
    value = aws_cloudfront_distribution.s3_distribution.domain_name
}
