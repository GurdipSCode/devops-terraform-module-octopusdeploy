variable "tag_sets" {
  description = "Map of Octopus Deploy tenant tag sets and their associated tags."

  type = map(object({
    name        = string
    description = optional(string, "")
    sort_order  = optional(number, 0)

    tags = optional(list(object({
      name        = string
      description = optional(string, "")
      color       = optional(string, "#3498DB")
      sort_order  = optional(number, 0)
    })), [])
  }))

  default = {}
}
