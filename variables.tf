variable "spring_cloud_customized_accelerators" {
  description = <<EOT
Map of spring_cloud_customized_accelerators, attributes below
Required:
    - name
    - spring_cloud_accelerator_id
    - git_repository (block):
        - basic_auth (optional, block):
            - password (required)
            - username (required)
        - branch (optional)
        - ca_certificate_id (optional)
        - commit (optional)
        - git_tag (optional)
        - interval_in_seconds (optional)
        - path (optional)
        - ssh_auth (optional, block):
            - host_key (optional)
            - host_key_algorithm (optional)
            - private_key (required)
        - url (required)
Optional:
    - accelerator_tags
    - accelerator_type
    - description
    - display_name
    - icon_url
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name                        = string
    spring_cloud_accelerator_id = string
    accelerator_tags            = optional(list(string))
    accelerator_type            = optional(string)
    description                 = optional(string)
    display_name                = optional(string)
    icon_url                    = optional(string)
    git_repository = object({
      basic_auth = optional(object({
        password = string
        username = string
      }))
      branch              = optional(string)
      ca_certificate_id   = optional(string)
      commit              = optional(string)
      git_tag             = optional(string)
      interval_in_seconds = optional(number)
      path                = optional(string)
      ssh_auth = optional(object({
        host_key           = optional(string)
        host_key_algorithm = optional(string)
        private_key        = string
      }))
      url = string
    })
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        length(v.git_repository.url) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.git_repository.basic_auth == null || (length(v.git_repository.basic_auth.username) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.git_repository.basic_auth == null || (length(v.git_repository.basic_auth.password) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.git_repository.ssh_auth == null || (length(v.git_repository.ssh_auth.private_key) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.git_repository.ssh_auth == null || (v.git_repository.ssh_auth.host_key == null || (length(v.git_repository.ssh_auth.host_key) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.git_repository.ssh_auth == null || (v.git_repository.ssh_auth.host_key_algorithm == null || (length(v.git_repository.ssh_auth.host_key_algorithm) > 0))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.git_repository.branch == null || (length(v.git_repository.branch) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.git_repository.commit == null || (length(v.git_repository.commit) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.git_repository.git_tag == null || (length(v.git_repository.git_tag) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.git_repository.interval_in_seconds == null || (v.git_repository.interval_in_seconds >= 10)
      )
    ])
    error_message = "must be at least 10"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.git_repository.path == null || (length(v.git_repository.path) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.accelerator_tags == null || (alltrue([for x in v.accelerator_tags : length(x) > 0]))
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.accelerator_type == null || (contains(["Accelerator", "Fragment"], v.accelerator_type))
      )
    ])
    error_message = "must be one of: \"Accelerator\", \"Fragment\""
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.description == null || (length(v.description) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.display_name == null || (length(v.display_name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.spring_cloud_customized_accelerators : (
        v.icon_url == null || (length(v.icon_url) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

