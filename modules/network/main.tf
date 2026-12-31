resource "lxd_network" "this" {
  name = var.name
  type = "bridge"

  config = merge({
    "ipv4.address" = var.ipv4_address
    "ipv4.nat"     = "true"
    "ipv6.address" = "none"
  }, var.extra_config)
}
