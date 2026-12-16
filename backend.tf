# backend created to enable and encrypt terraform state files .
terraform{
    backend "s3"{
       bucket = "my-remote-bucket"
       region = "us-east-1"
       key = "s3-static-website-terraform/terraform.tfstate"
       dynamodb_table = "lock-files"
       encrypt = true
}
}