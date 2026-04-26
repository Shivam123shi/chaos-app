resource "aws_s3_bucket" "terraform_state" {
  bucket = "shiv-terra-state-bucket-1941"
  force_destroy = true
  tags = {
    Name       = "Terraform State Bucket"
    Environment = "Dev"
  }
}
