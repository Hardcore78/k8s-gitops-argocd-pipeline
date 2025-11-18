terraform {
  required_providers {
    incus = {
      source  = "lxc/incus"
      version = "~> 0.5"
    }
  }
}

provider "incus" {}

############################
# VM 1 : k3s MANAGER
############################
resource "incus_instance" "vm" {
  name    = "k3s-manager"
  type    = "virtual-machine"
  project = "user-1000"
  image   = "images:ubuntu/22.04/cloud"

  # Réseau (IP fixe)
  device {
    name = "eth0"
    type = "nic"
    properties = {
      network        = "incusbr0"
      "ipv4.address" = "10.246.42.10"
    }
  }

  config = {
    # 🔹 LIMITES INCUS
    "limits.memory"        = "2GiB"
    "limits.cpu"           = "2"
    

    # 🔹 cloud-init MANAGER
    "user.user-data" = templatefile("${path.module}/cloud-init.yaml", {
      ssh_public_key = var.ssh_public_key
      password       = "Devops123!"
      k3s_token      = var.k3s_token
      gitlab_token   = var.gitlab_token
    })
  }
}

############################
# VM 2 : k3s WORKER
############################
resource "incus_instance" "vm2" {
  depends_on = [incus_instance.vm]

  name    = "k3s-worker"
  type    = "virtual-machine"
  project = "user-1000"
  image   = "images:ubuntu/22.04/cloud"

  # Réseau (IP dynamique)
  device {
    name = "eth0"
    type = "nic"
    properties = {
      network = "incusbr0"
    }
  }

  config = {
    # 🔹 LIMITES INCUS
    "limits.memory"        = "2GiB"
    "limits.cpu"           = "2"
    

    # 🔹 cloud-init WORKER
    "user.user-data" = templatefile("${path.module}/cloud-init-worker.yaml", {
      ssh_public_key = var.ssh_public_key
      password       = "Devops123!"
      server_ip      = "10.246.42.10"
      k3s_token      = var.k3s_token
    })
  }
}
