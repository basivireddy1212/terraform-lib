resource "google_kms_key_ring" "keyring" {
  name     = var.kms_key_ring_name
  location = var.location
  project  = var.project_id
}


  