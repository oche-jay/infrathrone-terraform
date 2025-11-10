output "bucket_name" {
  value = aws_s3_bucket.my_bucket.bucket
}

output "ebs_volume_id" {
  value = aws_ebs_volume.my_volume.id
}