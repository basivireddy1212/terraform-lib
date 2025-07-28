resource "google_kms_crypto_key" "key" {
  name            = var.kms_key_name
  key_ring        = var.key_ring
  rotation_period = "7776000s"

  lifecycle {
    prevent_destroy = false
    # prevent_destroy is set to false to allow the key to be deleted if necessary.
    # This is useful during development or if the key needs to be recreated.
  }
}