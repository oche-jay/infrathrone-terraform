terraform {
  required_version = ">= 1.3.0"

  required_providers {
    google = {
      source = "hashicorp/google"
      version = "< 7.0.0"
    }
  }
}

provider "google" {
  project     = var.gcp_project
  region      = var.gcp_region
  zone        = var.gcp_zone

  default_labels = {
    created-by = "oche_ejembi"
    goog-ops-agent-policy = "enabled"
  }
}