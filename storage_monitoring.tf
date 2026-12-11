resource "google_storage_bucket" "lab" {
  name                        = "${var.project_id}-lab-${random_id.server.hex}"
  location                    = var.region
  uniform_bucket_level_access = true
  force_destroy               = true
  depends_on                  = [google_project_service.apis]
}

resource "google_monitoring_alert_policy" "high_cpu" {
  display_name = "Lab VMs - high CPU"
  combiner     = "OR"

  conditions {
    display_name = "CPU above 80% for 5 minutes"
    condition_threshold {
      filter          = "resource.type = \"gce_instance\" AND metric.type = \"compute.googleapis.com/instance/cpu/utilization\""
      comparison      = "COMPARISON_GT"
      threshold_value = 0.8
      duration        = "300s"
      aggregations {
        alignment_period   = "60s"
        per_series_aligner = "ALIGN_MEAN"
      }
    }
  }

  depends_on = [google_project_service.apis]
}

output "bucket_name" {
  value = google_storage_bucket.lab.name
}