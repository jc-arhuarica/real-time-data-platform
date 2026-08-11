resource "aws_mskconnect_connector" "this" {

  name = var.name

  kafkaconnect_version = var.kafka_version

  service_execution_role_arn = var.execution_role_arn

  capacity {

    autoscaling {

      mcu_count = var.mcu_count

      min_worker_count = var.min_worker_count

      max_worker_count = var.max_worker_count

      scale_in_policy {

        cpu_utilization_percentage = var.scale_in_cpu

      }

      scale_out_policy {

        cpu_utilization_percentage = var.scale_out_cpu

      }

    }

  }

  kafka_cluster {

    apache_kafka_cluster {

      bootstrap_servers = var.bootstrap_servers

      vpc {

        security_groups = var.security_groups

        subnets = var.subnet_ids

      }

    }

  }

  kafka_cluster_client_authentication {

    authentication_type = "NONE"

  }

  kafka_cluster_encryption_in_transit {

    encryption_type = "PLAINTEXT"

  }

  plugin {

    custom_plugin {

      arn = var.plugin_arn

      revision = var.plugin_revision

    }

  }

  worker_configuration {

    arn = var.worker_configuration_arn

    revision = var.worker_configuration_revision

  }

  connector_configuration = var.connector_configuration



}