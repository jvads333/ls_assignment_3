variable "vms" {
  description = "Default nodes"
  type        = map(any)
  default     = {}
}

variable "uri" {
  description = "Provide the uri the provider should connect to e.g. qemu:///system"
  type = string
  default = "qemu:///system"
}
