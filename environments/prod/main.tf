provider "google" {
  project     = var.gcp_project
  region      = var.gcp_region
  zone        = var.gcp_zone

  default_labels = {
    created-by = "oche_ejembi"
    goog-ops-agent-policy = "enabled"
  }
}