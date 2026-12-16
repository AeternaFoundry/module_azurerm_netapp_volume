variable "netapp_volumes" {
  description = <<EOT
Map of netapp_volumes, attributes below
Required:
    - account_name
    - location
    - name
    - pool_name
    - resource_group_name
    - service_level
    - storage_quota_in_gb
    - subnet_id
    - volume_path
Optional:
    - accept_grow_capacity_pool_for_short_term_clone_split
    - azure_vmware_data_store_enabled
    - breakthrough_mode_enabled
    - create_from_snapshot_resource_id
    - encryption_key_source
    - kerberos_enabled
    - key_vault_private_endpoint_id
    - large_volume_enabled
    - network_features
    - protocols
    - security_style
    - smb3_protocol_encryption_enabled
    - smb_access_based_enumeration_enabled
    - smb_continuous_availability_enabled
    - smb_non_browsable_enabled
    - snapshot_directory_visible
    - tags
    - throughput_in_mibps
    - zone
    - cool_access (block):
        - coolness_period_in_days (required)
        - retrieval_policy (required)
        - tiering_policy (required)
    - data_protection_advanced_ransomware (block):
        - protection_enabled (required)
    - data_protection_backup_policy (block):
        - backup_policy_id (required)
        - backup_vault_id (required)
        - policy_enabled (optional)
    - data_protection_replication (block):
        - endpoint_type (optional)
        - remote_volume_location (required)
        - remote_volume_resource_id (required)
        - replication_frequency (required)
    - data_protection_snapshot_policy (block):
        - snapshot_policy_id (required)
    - export_policy_rule (block):
        - allowed_clients (required)
        - kerberos_5_read_only_enabled (optional)
        - kerberos_5_read_write_enabled (optional)
        - kerberos_5i_read_only_enabled (optional)
        - kerberos_5i_read_write_enabled (optional)
        - kerberos_5p_read_only_enabled (optional)
        - kerberos_5p_read_write_enabled (optional)
        - protocol (optional)
        - root_access_enabled (optional)
        - rule_index (required)
        - unix_read_only (optional)
        - unix_read_write (optional)
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    account_name                                         = string
    location                                             = string
    name                                                 = string
    pool_name                                            = string
    resource_group_name                                  = string
    service_level                                        = string
    storage_quota_in_gb                                  = number
    subnet_id                                            = string
    volume_path                                          = string
    accept_grow_capacity_pool_for_short_term_clone_split = optional(string)
    azure_vmware_data_store_enabled                      = optional(bool)
    breakthrough_mode_enabled                            = optional(bool)
    create_from_snapshot_resource_id                     = optional(string)
    encryption_key_source                                = optional(string)
    kerberos_enabled                                     = optional(bool)
    key_vault_private_endpoint_id                        = optional(string)
    large_volume_enabled                                 = optional(bool)
    network_features                                     = optional(string)
    protocols                                            = optional(set(string))
    security_style                                       = optional(string)
    smb3_protocol_encryption_enabled                     = optional(bool)
    smb_access_based_enumeration_enabled                 = optional(bool)
    smb_continuous_availability_enabled                  = optional(bool)
    smb_non_browsable_enabled                            = optional(bool)
    snapshot_directory_visible                           = optional(bool)
    tags                                                 = optional(map(string))
    throughput_in_mibps                                  = optional(number)
    zone                                                 = optional(string)
    cool_access = optional(object({
      coolness_period_in_days = number
      retrieval_policy        = string
      tiering_policy          = string
    }))
    data_protection_advanced_ransomware = optional(object({
      protection_enabled = bool
    }))
    data_protection_backup_policy = optional(object({
      backup_policy_id = string
      backup_vault_id  = string
      policy_enabled   = optional(bool)
    }))
    data_protection_replication = optional(object({
      endpoint_type             = optional(string)
      remote_volume_location    = string
      remote_volume_resource_id = string
      replication_frequency     = string
    }))
    data_protection_snapshot_policy = optional(object({
      snapshot_policy_id = string
    }))
    export_policy_rule = optional(list(object({
      allowed_clients                = set(string)
      kerberos_5_read_only_enabled   = optional(bool)
      kerberos_5_read_write_enabled  = optional(bool)
      kerberos_5i_read_only_enabled  = optional(bool)
      kerberos_5i_read_write_enabled = optional(bool)
      kerberos_5p_read_only_enabled  = optional(bool)
      kerberos_5p_read_write_enabled = optional(bool)
      protocol                       = optional(list(string))
      root_access_enabled            = optional(bool)
      rule_index                     = number
      unix_read_only                 = optional(bool)
      unix_read_write                = optional(bool)
    })))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.export_policy_rule == null || (length(v.export_policy_rule) <= 5)
      )
    ])
    error_message = "Each export_policy_rule list must contain at most 5 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        can(regex("^[a-zA-Z][-_\\da-zA-Z]{0,63}$", v.name))
      )
    ])
    error_message = "must be between 1 and 64 characters in length and start with letters and contains only letters, numbers, underscore or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.zone == null || (length(v.zone) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        can(regex("^[-_\\da-zA-Z]{3,64}$", v.account_name))
      )
    ])
    error_message = "must be between 3 and 64 characters in length and contains only letters, numbers, underscore or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        can(regex("^[\\da-zA-Z][-_\\da-zA-Z]{2,63}$", v.pool_name))
      )
    ])
    error_message = "must be between 3 and 64 characters in length and start with letters or numbers and contains only letters, numbers, underscore or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        can(regex("^[a-zA-Z][-\\da-zA-Z]{0,79}$", v.volume_path))
      )
    ])
    error_message = "must be between 1 and 80 characters in length and start with letters and contains only letters, numbers or hyphens"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        contains(["Premium", "Standard", "Ultra", "Flexible"], v.service_level)
      )
    ])
    error_message = "must be one of: \"Premium\", \"Standard\", \"Ultra\", \"Flexible\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        can(regex("^(/[^/]+/[^/]+)+$", v.subnet_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.create_from_snapshot_resource_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.create_from_snapshot_resource_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.accept_grow_capacity_pool_for_short_term_clone_split == null || (contains(["Accepted", "Declined"], v.accept_grow_capacity_pool_for_short_term_clone_split))
      )
    ])
    error_message = "must be one of: \"Accepted\", \"Declined\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.network_features == null || (contains(["Basic", "Standard"], v.network_features))
      )
    ])
    error_message = "must be one of: \"Basic\", \"Standard\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.protocols == null || (alltrue([for x in v.protocols : contains(["NFSv3", "NFSv4.1", "CIFS"], x)]))
      )
    ])
    error_message = "must be one of: \"NFSv3\", \"NFSv4.1\", \"CIFS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.security_style == null || (contains(["ntfs", "unix"], v.security_style))
      )
    ])
    error_message = "must be one of: \"ntfs\", \"unix\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.storage_quota_in_gb >= 50 && v.storage_quota_in_gb <= 2457600
      )
    ])
    error_message = "must be between 50 and 2457600"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.throughput_in_mibps == null || (v.throughput_in_mibps >= 1.0)
      )
    ])
    error_message = "must be at least 1.0"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.export_policy_rule == null || alltrue([for item in v.export_policy_rule : (item.rule_index >= 1 && item.rule_index <= 5)])
      )
    ])
    error_message = "must be between 1 and 5"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.export_policy_rule == null || alltrue([for item in v.export_policy_rule : (alltrue([for x in item.allowed_clients : can(regex("^([0-9]{1,3}\\.){3}[0-9]{1,3}(/([0-9]|[1-2][0-9]|3[0-2]))?$", x))]))])
      )
    ])
    error_message = "must start with IPV4 address and/or slash, number of bits (0-32) as prefix. Example: 127.0.0.1/8"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.export_policy_rule == null || alltrue([for item in v.export_policy_rule : (item.protocol == null || (alltrue([for x in item.protocol : contains(["NFSv3", "NFSv4.1", "CIFS"], x)])))])
      )
    ])
    error_message = "must be one of: \"NFSv3\", \"NFSv4.1\", \"CIFS\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.data_protection_replication == null || (v.data_protection_replication.endpoint_type == null || (contains(["dst"], v.data_protection_replication.endpoint_type)))
      )
    ])
    error_message = "must be one of: \"dst\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.data_protection_replication == null || (length(trimspace(v.data_protection_replication.remote_volume_location)) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.data_protection_replication == null || (can(regex("^(/[^/]+/[^/]+)+$", v.data_protection_replication.remote_volume_resource_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.data_protection_replication == null || (contains(["10minutes", "daily", "hourly"], v.data_protection_replication.replication_frequency))
      )
    ])
    error_message = "must be one of: \"10minutes\", \"daily\", \"hourly\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.data_protection_snapshot_policy == null || (can(regex("^(/[^/]+/[^/]+)+$", v.data_protection_snapshot_policy.snapshot_policy_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.data_protection_backup_policy == null || (can(regex("^(/[^/]+/[^/]+)+$", v.data_protection_backup_policy.backup_policy_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.data_protection_backup_policy == null || (can(regex("^(/[^/]+/[^/]+)+$", v.data_protection_backup_policy.backup_vault_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.encryption_key_source == null || (contains(["Microsoft.KeyVault", "Microsoft.NetApp"], v.encryption_key_source))
      )
    ])
    error_message = "must be one of: \"Microsoft.KeyVault\", \"Microsoft.NetApp\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.key_vault_private_endpoint_id == null || (can(regex("^(/[^/]+/[^/]+)+$", v.key_vault_private_endpoint_id)))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.cool_access == null || (contains(["Default", "Never", "OnRead"], v.cool_access.retrieval_policy))
      )
    ])
    error_message = "must be one of: \"Default\", \"Never\", \"OnRead\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.cool_access == null || (contains(["Auto", "SnapshotOnly"], v.cool_access.tiering_policy))
      )
    ])
    error_message = "must be one of: \"Auto\", \"SnapshotOnly\""
  }
  validation {
    condition = alltrue([
      for k, v in var.netapp_volumes : (
        v.cool_access == null || (v.cool_access.coolness_period_in_days >= 2 && v.cool_access.coolness_period_in_days <= 183)
      )
    ])
    error_message = "must be between 2 and 183"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

