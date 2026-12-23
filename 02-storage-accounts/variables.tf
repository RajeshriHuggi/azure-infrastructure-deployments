variable "subscription_id" {
  type = string
}
variable "location" {
  type = string
  default = "centralindia"
}
variable "resource_group_name" {
  type = string
  default = "rg-storage-lab"
}
variable "storage_account_name" {
  type = string
  validation {
    condition = can(regex("^[a-z0-9]{3,24}$", var.storage_account_name))
    error_message = "Use 3–24 lowercase letters or digits."
  }
}
