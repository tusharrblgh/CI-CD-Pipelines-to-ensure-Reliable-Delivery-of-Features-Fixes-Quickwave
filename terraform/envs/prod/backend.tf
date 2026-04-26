terraform { backend "s3" { bucket = "quickwave-tfstate-dev" key = "quickwave/dev.tfstate" region = "ap-south-1" dynamodb_table = "quickwave-tf-lock" encrypt = true } }
