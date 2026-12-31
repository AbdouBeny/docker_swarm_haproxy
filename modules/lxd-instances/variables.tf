variable "instances" {
  description = "Pour chaque instance, la liste de ses périphériques"
  type = map(map(object({
    type       = string
    properties = map(string)
  })))
}

variable "config" {
  type = map(string)
}

variable "image" {
  type    = string
  default = "ubuntu:24.04"
}
