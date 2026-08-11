variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}

variable "aws_region" {
  type = string
}

variable "vpc_id" {
  type = string
}

variable "private_subnet_ids" {
  type = list(string)
}

variable "kafka_version" {
  type = string
}

variable "kafka_node_count" {
  type = number
}

variable "kafka_instance_type" {
  type = string
}

variable "ebs_volume_size" {
  type = number
}

variable "kafka_default_replication_factor" {
  type = number
}

variable "kafka_num_partitions" {
  type = number
}

variable "ebs_provisioned_throughput_enabled" {
  type    = bool
  default = false
}

variable "ebs_provisioned_volume_throughput" {
  type    = number
  default = 250
}