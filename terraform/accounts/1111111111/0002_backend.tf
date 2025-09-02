terraform {
  backend "s3" {
    bucket = "mybucket_1111111111"
    key    = "path/to/my/key"
    region = "us-east-1"
  }
}