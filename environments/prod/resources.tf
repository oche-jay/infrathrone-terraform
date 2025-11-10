module "bastion" {
    source = "../../modules/compute"
    instance_name = "bastion-prod"
    machine_type  = "e2-medium" 
    gcp_zone      = var.gcp_zone
    region        = var.gcp_region
    environment   = var.environment 
    ami_id        = "projects/ubuntu-os-cloud/global/images/ubuntu-minimal-2204-jammy-v20251022"
}

module "app_server" {
    source = "../../modules/compute"
    instance_name = "app-server-prod"
    machine_type  = "e2-standard-4" 
    gcp_zone      = var.gcp_zone
    region        = var.gcp_region
    environment   = var.environment
    ami_id        = "projects/ubuntu-os-cloud/global/images/ubuntu-minimal-2204-jammy-v20251022"
    enable_public_ip = false
}

module "ops_agent_policy" {
  source          = "git::https://github.com/terraform-google-modules/terraform-google-cloud-operations.git//modules/ops-agent-policy?ref=v0.6.0"
  project         = "velvety-decoder-851"
  zone            = "europe-west2-a"
  assignment_id   = "example-ops-agent-policy"
  agents_rule = {
    package_state = "installed"
    version = "latest"
  }
  instance_filter = {
    all = true
}
}