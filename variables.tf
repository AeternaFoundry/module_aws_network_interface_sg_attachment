variable "network_interface_sg_attachments" {
  description = <<EOT
Map of network_interface_sg_attachments, attributes below
Required:
    - network_interface_id
    - security_group_id
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    network_interface_id = string
    security_group_id    = string
    region               = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
}

