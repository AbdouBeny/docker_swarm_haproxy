variable "name" {
  type = string
}

variable "ipv4_address" {
  type = string
}

variable "extra_config" {
  type    = map(string)
  default = {}
}
