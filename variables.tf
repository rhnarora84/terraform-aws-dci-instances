

variable "instance_config_map" {
  type = map(object({
    instance_type = string
    ami = string
    ebs = bool

  }))

}
