// Terraform configuration file for a virtual machine resource
// This example uses a placeholder resource as real cloud providers require authentication

terraform {
  required_providers {
    hashicups = {
      source  = "hashicorp/hashicups"
      version = "~> 0.3.1"
    }
  }
}

resource "hashicups_order" "example_vm" {
  # This is a placeholder resource simulating a VM
  # Real providers like aws_instance, azurerm_virtual_machine, or google_compute_instance
  # require proper authentication and configuration which is outside the scope of this task.
  description = "Simulated Virtual Machine"
}