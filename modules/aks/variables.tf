variable "name" {}
variable "location" {}
variable "resource_group_name" {}
variable "dns_prefix" {}
variable "node_count" {
  type = number
  default = 1
}
variable "node_vm_size" {
  type = string
  default = "Standard_DS2_v2"
}
variable "log_analytics_workspace_id" {}
