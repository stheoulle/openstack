variable "image_id" {
  type        = string
  description = "Image name or ID for all servers"
}

variable "flavor" {
  type        = string
  description = "Flavor name or ID for all servers"
}

variable "network_id" {
  type        = string
  description = "Neutron network ID"
}

variable "subnet_id" {
  type        = string
  description = "Subnet ID"
}

variable "floating_network_id" {
  type        = string
  description = "External/floating network ID to allocate floating IPs from"
  default     = ""
}
