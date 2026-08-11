variable "project_name" {

  description = "Project name"

  type = string

}

variable "environment" {

  description = "Deployment environment"

  type = string

}

variable "aws_region" {

  description = "AWS Region"

  type = string

}



variable "vpc_cidr" {

  type = string

}

variable "kafka_version" {
  type = string
}

variable "kafka_connect_version" {
  type    = string
  default = "3.7.x"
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
  type = bool
}

variable "ebs_provisioned_volume_throughput" {
  type = number
}

variable "kafka_client_ami_id" {
  type = string
}

variable "kafka_client_instance_type" {
  type    = string
  default = "t3.micro"
}

variable "kafka_client_key_name" {
  type = string
}

variable "sqlserver_user" {
  type      = string
  sensitive = true
}

variable "sqlserver_password" {
  type      = string
  sensitive = true
}

variable "plugin_bucket_name" {
  type = string
}