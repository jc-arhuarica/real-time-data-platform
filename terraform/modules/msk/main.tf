resource "aws_security_group" "this" {
  name        = "msk-cluster-security-group-${var.environment}"
  description = "Allow MSK inbound traffic"
  vpc_id      = var.vpc_id

  tags = merge(
    local.common_tags
  )
}

resource "aws_vpc_security_group_ingress_rule" "msk_plaintext_ingress_rule" {
  security_group_id = aws_security_group.this.id

  description                  = "PLAINTEXT"
  referenced_security_group_id = aws_security_group.this.id
  from_port                    = 9092
  ip_protocol                  = "tcp"
  to_port                      = 9092

  tags = merge(
    local.common_tags
  )
}

resource "aws_vpc_security_group_ingress_rule" "msk_zookeeper_ingress_rule" {
  security_group_id = aws_security_group.this.id

  description                  = "Zookeeper"
  referenced_security_group_id = aws_security_group.this.id
  from_port                    = 2182
  ip_protocol                  = "tcp"
  to_port                      = 2182

  tags = merge(
    local.common_tags
  )
}

resource "aws_vpc_security_group_egress_rule" "msk_egress_rule" {
  security_group_id = aws_security_group.this.id

  description = "All Traffic"
  cidr_ipv4   = "0.0.0.0/0"
  ip_protocol = "-1"

  tags = merge(
    local.common_tags
  )
}

resource "aws_cloudwatch_log_group" "this" {
  name              = "msk-cluster-${var.environment}-logs"
  retention_in_days = 14

  tags = merge(
    local.common_tags
  )
}

resource "aws_msk_configuration" "this" {
  kafka_versions = [var.kafka_version]
  name           = "msk-cluster-configuration-${var.environment}"

  server_properties = <<PROPERTIES
auto.create.topics.enable = true
delete.topic.enable = true
default.replication.factor = ${var.kafka_default_replication_factor}
min.insync.replicas=2
num.partitions = ${var.kafka_num_partitions}
num.io.threads=8
num.network.threads=5
num.replica.fetchers=2
replica.lag.time.max.ms=30000
socket.receive.buffer.bytes=102400
socket.send.buffer.bytes=102400
socket.request.max.bytes=104857600
PROPERTIES
}

resource "aws_msk_cluster" "this" {
  cluster_name           = "msk-cluster-${var.environment}"
  kafka_version          = var.kafka_version
  number_of_broker_nodes = var.kafka_node_count

  broker_node_group_info {
    instance_type  = var.kafka_instance_type
    client_subnets = var.private_subnet_ids
    storage_info {
      ebs_storage_info {
        volume_size = var.ebs_volume_size
        dynamic "provisioned_throughput" {
          for_each = var.ebs_provisioned_throughput_enabled ? ["go"] : []

          content {
            enabled           = true
            volume_throughput = var.ebs_provisioned_volume_throughput
          }
        }

      }
    }
    security_groups = [aws_security_group.this.id]
  }

  client_authentication {
    unauthenticated = true
  }

  encryption_info {
    encryption_in_transit {
      client_broker = "PLAINTEXT"
      in_cluster    = true
    }
  }

  logging_info {
    broker_logs {
      cloudwatch_logs {
        enabled   = true
        log_group = aws_cloudwatch_log_group.this.name
      }
    }
  }

  configuration_info {
    arn      = aws_msk_configuration.this.arn
    revision = aws_msk_configuration.this.latest_revision
  }

  tags = merge(
    local.common_tags
  )
}
