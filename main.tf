module "front_network" {
  source = "./modules/network"

  name         = "lxdbr-front"
  ipv4_address = "10.10.20.1/24"
  extra_config = { "ipv4.dhcp.ranges" = "10.10.20.200-10.10.20.250" }
}

module "swarm_network" {
  source = "./modules/network"

  name         = "lxdbr-bridge"
  ipv4_address = "10.10.10.1/24"
}

module "haproxy" {
  source = "./modules/lxd-instances"

  config = {
    "boot.autostart"       = "true"
    "cloud-init.user-data" = templatefile("${path.root}/cloud-init/haproxy.yaml", {})
    # eth1 ne serait pas configuree sans ceci
    "cloud-init.network-config" = file("${path.root}/cloud-init/haproxy-network.yaml")
  }

  instances = {
    for name, h in local.haproxies : name => {
      eth0 = {
        type = "nic"
        properties = {
          "name"         = "eth0"
          "nictype"      = "bridged"
          "parent"       = module.front_network.name
          "ipv4.address" = h.front_ip
        }
      }
      eth1 = {
        type = "nic"
        properties = {
          "name"         = "eth1"
          "nictype"      = "bridged"
          "parent"       = module.swarm_network.name
          "ipv4.address" = h.back_ip
        }
      }
    }
  }
}

module "load_balancer" {
  source = "./modules/lxd-instances"

  config = {
    "security.nesting"     = "true"
    "boot.autostart"       = "true"
    "cloud-init.user-data" = templatefile("${path.root}/cloud-init/lb.yaml", {})
  }

  instances = {
    for name, lb in local.load_balancers : name => {
      eth0 = {
        type = "nic"
        properties = {
          "nictype"      = "bridged"
          "parent"       = module.swarm_network.name
          "ipv4.address" = lb.ip
        }
      }
    }
  }
}

module "swarm_node" {
  source = "./modules/lxd-instances"

  config = {
    "security.nesting"     = "true"
    "linux.kernel_modules" = "overlay,br_netfilter,ip_vs,ip_vs_rr,xt_ipvs,xt_conntrack,vxlan"
    "boot.autostart"       = "true"
    "cloud-init.user-data" = templatefile("${path.root}/cloud-init/swarm.yaml", {})
  }

  instances = {
    for name, node in local.nodes : name => {
      eth0 = {
        type = "nic"
        properties = {
          "nictype"      = "bridged"
          "parent"       = module.swarm_network.name
          "ipv4.address" = node.ip
        }
      }
      wpdata = {
        type = "disk"
        properties = {
          "source" = "/srv/wp-html"
          "path"   = "/srv/wp-html"
          "shift"  = "true"
        }
      }
    }
  }
}
