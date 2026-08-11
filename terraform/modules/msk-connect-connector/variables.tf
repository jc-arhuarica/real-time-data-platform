variable "name" {
  type = string
}

variable "kafka_cluster_arn" {
  type = string
}

variable "bootstrap_servers" {
  type = string
}

variable "kafka_version" {
  type = string
}

variable "plugin_arn" {
  type = string
}

variable "plugin_revision" {
  type = number
}

variable "worker_configuration_arn" {
  type = string
}

variable "worker_configuration_revision" {
  type = number
}

variable "execution_role_arn" {
  type = string
}

variable "subnet_ids" {
  type = list(string)
}

variable "security_groups" {
  type = list(string)
}

variable "connector_configuration" {
  type = map(string)
}

variable "mcu_count" {
  type    = number
  default = 1
}

variable "min_worker_count" {
  type    = number
  default = 1
}

variable "max_worker_count" {
  type    = number
  default = 2
}

variable "scale_in_cpu" {
  default = 20
}

variable "scale_out_cpu" {
  default = 80
}
