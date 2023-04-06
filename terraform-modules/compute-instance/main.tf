locals {
    use_random_id = var.instance_count > 1 || var.use_random_id
}

locals {
    os_familly = {
        ubuntu = "ubuntu"
    }

    #boot_image = try()
    #disallow_min_cpu_platform = contains(["e2-micro", "e2-small"], var.machine_type)
    #is_min_cpu_platform = var.is_min_cpu_platform != ""
}

data "google_compute_subnetwork" "this" {
    name = var.subnetwork
    region = var.region
    project = var.subnetwork_project == "" ? var.project_id : var.subnetwork_project
}

resource "random_id" "random_instance_id_suffix" {
    count = var.instance_count
    byte_length = var.byte_length
}

resource "google_compute_instance" "vm_instance" {
    count = var.instance_count
    project = var.project_id
    name = local.use_random_id ? format("%s-%s", var.name, element(random_id.random_instance_id_suffix.*.hex, count.index)) : var.name
    machine_type = var.machine_type
    zone = element(var.zones, count.index)
    tags = var.network_tags
    can_ip_forword = var.ip_forwording
    metadata = var.metadata

    metadata_startup_script = var.metadata_startup_script == "" ? null : var.metadata_startup_script
    allow_stopping_for_update = true

}