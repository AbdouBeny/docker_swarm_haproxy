resource "lxd_instance" "this" {
  for_each = var.instances

  name   = each.key
  image  = var.image
  config = var.config

  dynamic "device" {
    for_each = each.value

    content {
      name       = device.key
      type       = device.value.type
      properties = device.value.properties
    }
  }
}
