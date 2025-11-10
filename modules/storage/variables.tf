variable "bucket_name" {
  description = "The name of the S3 bucket"
  type        = string
}

variable "storage_class" {
  description = "The storage class for the S3 bucket"
  type        = string
  default     = "STANDARD"
}

variable "ebs_volume_size" {
  description = "The size of the EBS volume in GiB"
  type        = number
  default     = 8
}

variable "ebs_volume_type" {
  description = "The type of the EBS volume"
  type        = string
  default     = "gp2"
}