

variable bucket-name {
    type = string
    description = "Name of the Bucket"
    default = "my-first-bucket-dated-13-12-2026"
}

variable object_names {
    default = [
        "index.html",
        "error.html"
    ]
}
variable distribution-name {
    default = "s3-cloudfront-distribution-dated-13-12-2026"
    type = string
}

variable domain-name {
    default = "foodhublocal.mooo.com"
    type = string
}