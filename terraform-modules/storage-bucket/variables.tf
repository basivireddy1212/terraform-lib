variable "name" {
    description = "bucket Name"
    type = string
}

variable "location" {
    type = string
}

variable "bindings" {
    type = any
    default = {
    }
}

variable "project_id" {
    type = string
}

variable "use_random_suffix" {
    default = true
}

variable "uniform_bucket_level_access" {
    default = false
}

variable "cors" {
    default = {}
}

variable "lifecycle_rule" {
    default = []
}

variable "purpose" {
    default = "test"
}

variable "organization_labels" {
    type = object({
        purpose = string
    })
}

variable "environment" {
    type = string
    default = "dev"
}

variable "gcp_project_name" {
    type = string
    default = "dev"
}


variable "force_destroy" {
    type = bool
    default = false
}