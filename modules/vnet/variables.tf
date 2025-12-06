variable "name" {}
variable "location" {}
variable "resource_group_name" {}
variable "address_space" {
  type = list(string)
}
variable "app_subnet_prefixes" {
  type = list(string)
}
