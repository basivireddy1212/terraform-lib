output "kms_key_name" {
    description = "name of service account"
    value = google_kms_crypto_key.key.name
}