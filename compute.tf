resource "google_compute_instance_template" "vm" {
  name_prefix  = "lab-vm-"
  machine_type = var.machine_type
  tags         = ["lab-vm"]

  disk {
    source_image = "debian-cloud/debian-12"
    boot         = true
    auto_delete  = true
  }

  network_interface {
    subnetwork = google_compute_subnetwork.subnet.id
    access_config {}
  }

  lifecycle {
    create_before_destroy = true
  }
}

resource "google_compute_instance_group_manager" "vms" {
  name               = "lab-vm-group"
  base_instance_name = "lab-vm"
  zone               = var.zone
  target_size        = var.vm_count

  version {
    instance_template = google_compute_instance_template.vm.id
  }
}

output "vm_count" {
  value = var.vm_count
}