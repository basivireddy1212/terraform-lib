

variable "project_id" {
    type = string
}

variable "region" {
    type = string
}

variable "zones" {
    type = list(string)
}

variable "network" {
    type = string
    default = null
}

variable "subnetwork" {
    type = string
    default = null
}

variable "subnetwork_project" {
    type = string
    default = null
}



variable "machine_type" {
    type = string
    default = null
}

variable "organization_labels" {
    type = object({
        purpose = string
    })
}

variable "disk_image_name" {
    type = string
    default = null
}



variable "boot_disk_size" {
    type = number
    default = null
}

variable "metadata" {
    type = map(string)
    default = {}
}

variable "metadata_startup_script" {
    type = string
    default = ""
}

variable "ip_forwording" {
    default = false
}


