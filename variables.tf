variable "do_token" {
  description = "DigitalOcean API Token"
  type        = string
  sensitive   = true
}

variable "droplet_name" {
  description = "Droplet Name"
  type        = string
  default     = "terraform-droplet"
}

variable "region" {
  description = "DigitalOcean Region"
  type        = string
  default     = "blr1"
}

variable "size" {
  description = "Droplet Size"
  type        = string
  default     = "s-1vcpu-1gb"
}

variable "image" {
  description = "Operating System"
  type        = string
  default     = "ubuntu-24-04-x64"
}

variable "ssh_key_name" {
  description = "SSH Key Name in DigitalOcean"
  type        = string
}
