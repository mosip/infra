# cluster_name, aws_provider_region, vpc_name come from profiles/<profile>/aws/common.tfvars
# (shared across every component). Everything below is compute-specific and lives
# in this component's own profiles/<profile>/aws/<component>.tfvars.

variable "cluster_name" { type = string }
variable "aws_provider_region" { type = string }
variable "vpc_name" { type = string }

variable "specific_availability_zones" {
  description = "Specific AZs for VM deployment — [] uses all available AZs in the region (recommended, avoids InsufficientInstanceCapacity)"
  type        = list(string)
  default     = []
}

variable "ami" { type = string }
variable "nginx_ami" {
  description = "nginx node AMI (Ubuntu 26.04 for the TLS policy, mosip/infra#605). Empty = ami."
  type        = string
  default     = ""
}
variable "ssh_key_name" { type = string }
variable "nginx_instance_type" { type = string }
variable "k8s_instance_type" { type = string }
variable "nginx_node_root_volume_size" { type = number }
variable "k8s_instance_root_volume_size" { type = number }

variable "k8s_control_plane_node_count" { type = number }
variable "k8s_etcd_node_count" { type = number }
variable "k8s_worker_node_count" { type = number }

variable "attach_certbot_profile" {
  description = "Give nginx the certbot Route53 instance profile from the iam component (tls_mode dns01 + route53). Set false otherwise."
  type        = bool
  default     = true
}

# Desired power state — see profiles/<profile>/aws/compute.tfvars
variable "k8s_instance_state" {
  type    = string
  default = null
}
variable "k8s_node_state" {
  type    = map(string)
  default = {}
}
variable "nginx_instance_state" {
  type    = string
  default = null
}

# Per-node instance type override — see profiles/<profile>/aws/compute.tfvars
variable "k8s_node_instance_type" {
  type    = map(string)
  default = {}
}
