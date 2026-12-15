# Simple Static Website hosting using terraform.

# Flow of Request
```
User --> (foodhublocal.mooo.com) --> Route53 --> Cloudfront --> Edge location (if cache is available)--> request is served 
``` 
```
User --> (foodhublocal.mooo.com) --> Route53 --> Cloudfront --> Edge location (if cache not available)--> Cloudfront retrieve data from S3 --> request is served 
``` 

## Technologies Used:

1) AWS Route53
2) AWS Certificate Manager
3) AWS CloudFront Service
4) AWS S3 Service

# Project Structure
```text
.
├── main.tf
|── route53.tf
|── certificate.tf
├── variables.tf
├── outputs.tf
├── provider.tf
├── terraform.tfvars
├── index.html
├── error.html
├── diagrams
│   │   └── architecture.png
└── README.md