provider "google" {
    project = var.gcp_project_id
    region = "us-central1"
    zone = "us-central1-a"  
}

variable "gcp_project_id" {
    type = string
    description = "The ID of the GCP project"
}

resource "google_compute_instance" "hkm_gcp_vm-01" {
    name = "jenkins-provisioned-instance"
    machine_type = "e2-micro"
    zone = "us-central1-a"

    boot_disk {
      initialize_params {
        image = "ubuntu-os-cloud/ubuntu-2204-lts"
      }
    }

    network_interface {
      network = "default"
      access_config {
        // Ephemeral public IP

      }
    }
}
