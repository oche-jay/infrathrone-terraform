resource "aws_s3_bucket" "example" {
  bucket = var.bucket_name
  acl    = var.acl
  tags   = var.tags
}

resource "aws_ebs_volume" "example" {
  availability_zone = var.availability_zone
  size             = var.size
  tags             = var.tags
}