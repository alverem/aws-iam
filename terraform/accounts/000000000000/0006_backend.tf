terraform {
  backend "s3" {
    bucket = "mybucket_000000000000"
    key    = "path/to/my/key"
    region = "us-east-1"
  }
}
