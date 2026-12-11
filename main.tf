# Random suffix so names are unique
resource "random_id" "server" {
  byte_length = 4
}

# Turn on the Google services this lab uses
resource "google_project_service" "apis" {
  for_each           = toset(["compute.googleapis.com", "storage.googleapis.com", "monitoring.googleapis.com"])
  service            = each.value
  disable_on_destroy = false
}