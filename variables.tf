variable "resource_group_name" {
  description = "Name of the existing resource group to deploy every resource in this module call into. This module does not create the resource group itself."
  type        = string
}

variable "location" {
  description = "Azure region for every resource created by this module call. Also the <region> segment of generated names, so it must be an approved region: eastus, westeurope, southcentralus, eastus2 or westus2."
  type        = string
}

variable "workload" {
  description = "Workload short name: the <workload> segment of generated names (lowercase alphanumeric, max 12 chars, e.g. \"payments\") and the `workload` tag. An entry's own `workload` overrides it for that entry."
  type        = string
}

variable "env" {
  description = "Environment: dev, test, staging or prod. The <env> segment of generated names and the `env` tag."
  type        = string
}

variable "instance" {
  description = "Default <instance> segment of generated names (1-999, rendered as 001). Give entries of the same map distinct names with their own `instance`."
  type        = number
  default     = 1
}

variable "owner" {
  description = "`owner` tag: email of the accountable person or team, e.g. cloud-ops@copeland.com."
  type        = string
}

variable "cost_center" {
  description = "`costCenter` tag in CC-NNNN format, e.g. CC-7200."
  type        = string
}

variable "managed_by" {
  description = "`managedBy` tag: bicep, terraform, portal or arm."
  type        = string
  default     = "terraform"
}

variable "recommended_tags" {
  description = "Recommended tags (runbook 3.2); unset fields are left off. See terraform-azure-tags for the allowed values."
  type = object({
    project             = optional(string)
    data_classification = optional(string)
    criticality         = optional(string)
    expiry_date         = optional(string)
    support_contact     = optional(string)
    backup_policy       = optional(string)
  })
  default = {}
}

variable "additional_tags" {
  description = "Extra tags applied to every resource of this module call. They never override the org tags (env, owner, costCenter, workload, managedBy and the recommended tags)."
  type        = map(string)
  default     = {}
}

variable "enable_telemetry" {
  description = "Default AVM telemetry opt-in/out applied to every resource created by this module call. See https://aka.ms/avm/telemetry. Overridden per-resource by that resource's own `enable_telemetry` attribute, if set."
  type        = bool
  default     = true
}

variable "dns_zones" {
  description = "Map of public DNS zones to create, keyed by an arbitrary caller-chosen map key. Mirrors the inputs of Azure/avm-res-network-dnszone/azurerm v0.2.1 (https://registry.terraform.io/modules/Azure/avm-res-network-dnszone/azurerm/0.2.1) 1:1 -- see upstream docs for the schema of any field typed `any`. `name`, `tags` and `enable_telemetry` (where present upstream) are handled specially by this wrapper; every other field is passed straight through unmodified. The entry's `tags` are merged with the org tags; the org tags win on conflicting keys."
  type = map(object({
    name             = string
    tags             = optional(map(string))
    enable_telemetry = optional(bool)
    cname_records    = optional(any, null)
    srv_records      = optional(any, null)
    a_records        = optional(any, null)
    aaaa_records     = optional(any, null)
    caa_records      = optional(any, null)
    mx_records       = optional(any, null)
    ns_records       = optional(any, null)
    ptr_records      = optional(any, null)
    txt_records      = optional(any, null)
  }))
  default = {}
}
