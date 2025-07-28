resource "google_kms_crypto_key" "key" {
  name            = var.kms_key_name
  key_ring        = var.key_ring
  rotation_period = "7776000s"

  lifecycle {
    prevent_destroy = true
  }
}