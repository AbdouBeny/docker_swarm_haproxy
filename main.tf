terraform {
  required_providers {
    lxd = {
      source  = "terraform-lxd/lxd"
      version = "~> 3.1"
    }
  }
}

provider "lxd" {
  remote {
    name    = "local"
    address = "unix://"
  }
}

locals {
  nodes = {
    "manager-1" = { role = "manager", ip = "10.10.10.11" }
    "manager-2" = { role = "manager", ip = "10.10.10.12" }
    "manager-3" = { role = "manager", ip = "10.10.10.13" }
    "worker-1"  = { role = "worker",  ip = "10.10.10.21" }
    "worker-2"  = { role = "worker",  ip = "10.10.10.22" }
    "worker-3"  = { role = "worker",  ip = "10.10.10.23" }
  }
}

resource "lxd_instance" "swarm_node" {
  for_each = local.nodes

  name  = each.key
  image = "ubuntu:24.04"

  config = {
    "security.nesting"     = "true"
    "security.privileged"  = "true"
    "linux.kernel_modules" = "overlay,br_netfilter,ip_vs,ip_vs_rr,xt_ipvs,xt_conntrack"
    "boot.autostart"       = "true"
    "cloud-init.user-data" = templatefile("${path.module}/cloud-init.yaml", {})
  }

  device {
    name = "eth0"
    type = "nic"
    properties = {
      "nictype"       = "bridged"
      "parent"        = lxd_network.swarm_bridge.name
      "ipv4.address" = each.value.ip
    }
  }
  device {
    name = "wpdata"
    type = "disk"
    properties = {
      "source" = "/srv/wp-html"
      "path"   = "/srv/wp-html"
    }
  }
}
