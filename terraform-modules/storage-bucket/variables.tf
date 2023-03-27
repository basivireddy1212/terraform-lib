varible "name" {
    description = "bucket Name"
    type = string
}

varible "location" {
    type = string
}

varible "bindings" {
    type = any
    default = {
    }
}

varible "project_id" {
    type = string
}

varible "use_random_suffix" {
    default = true
}

varible "uniform_bucket_level_access" {
    default = false
}

varible "cors" {
    default = {}
}

varible "lifecycle_rule" {
    default = []
}

varible "purpose" {
    default = "test"
}

variable "organization_labels" {
    type = object({
        purpose = string
    })
}