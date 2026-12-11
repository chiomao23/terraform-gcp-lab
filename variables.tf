variable "project_id" {
  default = "my-gcp-project-517410"
}

variable "region" {
  default = "us-central1"
}

variable "zone" {
  default = "us-central1-a"
}

variable "vm_count" {
  description = "How many VMs to run"
  default     = 1
}

variable "machine_type" {
  default = "e2-micro"
}

variable "my_ip" {
  description = "Your public IP with /32 - check at api.ipify.org"
  default     = "YOUR_IP/32"
}