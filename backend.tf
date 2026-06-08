terraform {
   backend "s3" {
     bucket = "nhan-terraform-state-2026"
     key    = "terraform.tfstate"
     region         = "ap-southeast-1"
     encrypt        = true
     dynamodb_table = "terraform-lock"     
   } 
}