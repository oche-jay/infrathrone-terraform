variable "instance_name" {
  description = "The name of the compute instance"
  type        = string
}  

variable "machine_type" {
  description = "The machine type of the compute instance"
  type        = string
} 

variable "gcp_zone" {
  description = "The GCP zone for the compute instance"
  type        = string
}

variable "ami_id" {
  description = "The AMI ID for the compute instance"
  type        = string
  default     = "projects/ubuntu-os-cloud/global/images/ubuntu-minimal-2204-jammy-v20251022"
}

variable "environment" {
  description = "The deployment environment (e.g., prod, dev)"
  type        = string
} 

variable "region" {
  description = "The region for the compute resources"
  type        = string
} 

variable "enable_public_ip" {
  description = "Flag to enable public IP for the instance"
  type        = bool
  default     = true
}

