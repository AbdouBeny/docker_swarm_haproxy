resource "lxd_network" "swarm_bridge" {
  name = "lxdbr-bridge"
  type = "bridge"

  config = {
    "ipv4.address" = "10.10.10.1/24"
    "ipv4.nat"     = "true"
    "ipv6.address" = "none"
  }
}
