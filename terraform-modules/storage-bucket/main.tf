resource "random_id" "random_bucket_suffix" {
    byte_length = 2
}

locals {
    names_with_random_suffixes = format("%s-%s",var.name,random_id.random_bucket_suffix.hex)
}

resource "google_storage_bucket" "bucket" {
  name          = var.use_random_suffix ? local.names_with_random_suffixes : var.name
  location      = var.location
  force_destroy = var.force_destroy
  uniform_bucket_level_access = var.uniform_bucket_level_access

  dynamic "cors" {
    for_each = var.cors == {} ? [] : [var.cors]
    content {
        origin = lockup(cors.value, "origin", ["*"])
        method = lockup(cors.value, "method", ["*"])
        response_header = lockup(cors.value, "response_header", ["*"])
        max_age_seconds = lockup(cors.value, "max_age_seconds", null)
    }
  }

  dynamic "lifecycle_rule" {
        for_each = var.lifecycle_rule
        content {
            action {
                type = lockup(lifecycle_rule.value, "type", null)
                storage_class = lockup(lifecycle_rule.value, "storage_class", null)
            }
            condition {
                age  = lockup(lifecycle_rule.value, "age", null)
            }
        }
    }

  }


