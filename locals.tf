locals {
  haproxies = {
    "haproxy-1" = { front_ip = "10.10.20.11", back_ip = "10.10.10.41" }
    "haproxy-2" = { front_ip = "10.10.20.12", back_ip = "10.10.10.42" }
  }

  load_balancers = {
    "lb-1" = { ip = "10.10.10.31" }
    "lb-2" = { ip = "10.10.10.32" }
  }
  nodes = {
    "manager-1" = { role = "manager", ip = "10.10.10.11" }
    "manager-2" = { role = "manager", ip = "10.10.10.12" }
    "manager-3" = { role = "manager", ip = "10.10.10.13" }
    "worker-1"  = { role = "worker",  ip = "10.10.10.21" }
    "worker-2"  = { role = "worker",  ip = "10.10.10.22" }
    "worker-3"  = { role = "worker",  ip = "10.10.10.23" }
  }
}
