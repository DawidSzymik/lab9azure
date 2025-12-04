variable "ARM_SA_TFSTATE_NAME" {
  description = "Nazwa Storage Account dla backendu stanu Terraform"
  type        = string
  nullable    = false
  # from ENV
}

variable "data_disk_size_gb" {
  description = "Rozmiar dysku danych w GB"
  type        = number
  default     = 0
}

variable "default_tags" {
  description = "Typowe tagi dla zasobów."
  type        = map(string)
  default = {
    environment = "dev"
    project     = "prc-lab"
    lab         = "09"
    group       = "14Kx"
    subgroup    = "K0x"
    owner       = "Xavras Wyżryn"
  }
}

variable "project" {
  description = "Nazwa projektu"
  type        = string
  default     = "azpkbc-lab09-jump-host"
}

# Użyj istniejącej Resource Group
variable "resource_group_name" {
  description = "Nazwa istniejącej grupy zasobów dla laboratoriów zwiazanych z VM"
  type        = string
  nullable    = false
  default     = "azpkbc-rg-advanced-labs"
}
