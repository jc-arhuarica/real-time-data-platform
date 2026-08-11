module "network" {

  source = "../../modules/network"

  project_name = var.project_name

  environment = var.environment

  aws_region = var.aws_region

  vpc_cidr = var.vpc_cidr

}

module "s3" {

  source = "../../modules/s3"

  project_name = var.project_name

  environment = var.environment

}

module "iam" {
  source = "../../modules/iam"

  project_name = var.project_name
  environment  = var.environment
  bucket_arn   = module.s3.bucket_arn
  aws_region   = var.aws_region
}

module "debezium_plugin" {

  source = "../../modules/msk-connect-plugins"

  name        = "debezium-sqlserver"
  description = "Debezium SQL Server"

  bucket_name = var.plugin_bucket_name

  key = "debezium-debezium-connector-sqlserver-3.1.2.zip"

}

module "s3_plugin" {

  source = "../../modules/msk-connect-plugins"

  name        = "confluent-s3-sink"
  description = "Confluent S3 Sink"

  bucket_name = var.plugin_bucket_name

  key = "confluentinc-kafka-connect.zip"

}

module "worker_configuration" {

  source = "../../modules/msk-connect-worker"

  name = "default-worker"

  properties = {

    "key.converter" = "org.apache.kafka.connect.storage.StringConverter"

    "value.converter" = "org.apache.kafka.connect.json.JsonConverter"

  }

}

module "msk" {

  source = "../../modules/msk"

  project_name = var.project_name

  environment = var.environment

  aws_region = var.aws_region

  vpc_id = module.network.vpc_id

  private_subnet_ids = module.network.private_subnet_ids

  kafka_version = var.kafka_version

  kafka_node_count = var.kafka_node_count

  kafka_instance_type = var.kafka_instance_type

  ebs_volume_size = var.ebs_volume_size

  kafka_default_replication_factor = var.kafka_default_replication_factor

  kafka_num_partitions = var.kafka_num_partitions

  ebs_provisioned_throughput_enabled = var.ebs_provisioned_throughput_enabled

  ebs_provisioned_volume_throughput = var.ebs_provisioned_volume_throughput

}

module "debezium_connector" {

  source = "../../modules/msk-connect-connector"

  name = "debezium-sqlserver"

  kafka_version = var.kafka_connect_version

  kafka_cluster_arn = module.msk.cluster_arn

  bootstrap_servers = module.msk.bootstrap_brokers

  execution_role_arn = module.iam.role_arn

  subnet_ids = module.network.private_subnet_ids

  security_groups = [
    module.msk.security_group_id
  ]

  plugin_arn      = module.debezium_plugin.arn
  plugin_revision = module.debezium_plugin.latest_revision

  worker_configuration_arn      = module.worker_configuration.arn
  worker_configuration_revision = module.worker_configuration.latest_revision

  connector_configuration = {

    "connector.class" = "io.debezium.connector.sqlserver.SqlServerConnector"

    "transforms.routeToTableName.regex" = "sqlserver_cdc_small\\.(.*)\\.(.*)\\.(.*)"

    "tasks.max" = "1"

    "transforms" = "routeToTableName"

    "transforms.routeToTableName.type" = "org.apache.kafka.connect.transforms.RegexRouter"

    "transforms.routeToTableName.replacement" = "$3"

    "database.server.name" = "my_unified_sql_server_v3"

    "topic.prefix" = "sqlserver_cdc"

    "database.hostname" = "LSNDEVSQL03.DEV.LOCAL"

    "database.port" = "42381"

    "database.user" = var.sqlserver_user

    "database.password" = var.sqlserver_password

    "database.names" = "CWMF_P20000"

    "database.encrypt" = "false"

    "database.trustServerCertificate" = "true"

    "table.include.list" = "dbo.SavedVisitAnswer,cp.SavedCPVisitAnswer,dbo.Z_Claim"

    "schema.history.internal.kafka.bootstrap.servers" = module.msk.bootstrap_brokers

    "schema.history.internal.kafka.topic" = "dbz_dbhistory.my_unified_sql_server_v3"

    "value.converter" = "org.apache.kafka.connect.json.JsonConverter"

    "value.converter.schemas.enable" = "false"

    "key.converter" = "org.apache.kafka.connect.json.JsonConverter"

    "key.converter.schemas.enable" = "false"

  }

  depends_on = [
    module.msk,
    module.iam,
    module.debezium_plugin,
    module.worker_configuration
  ]

}

module "s3_connector" {

  source = "../../modules/msk-connect-connector"

  name = "s3-sink"

  kafka_version = "2.7.1"

  kafka_cluster_arn = module.msk.cluster_arn

  bootstrap_servers = module.msk.bootstrap_brokers

  execution_role_arn = module.iam.role_arn

  subnet_ids = module.network.private_subnet_ids

  security_groups = [
    module.msk.security_group_id
  ]

  plugin_arn      = module.s3_plugin.arn
  plugin_revision = module.s3_plugin.latest_revision

  worker_configuration_arn      = module.worker_configuration.arn
  worker_configuration_revision = module.worker_configuration.latest_revision

  connector_configuration = {

    "connector.class" = "io.confluent.connect.s3.S3SinkConnector"

    "behavior.on.null.values" = "ignore"

    "tasks.max" = "3"

    "topics" = "SavedVisitAnswer,SavedCPVisitAnswer,Z_Claim"

    "topics.dir" = "incremental-rt-load/POC2"

    "s3.bucket.name" = module.s3.bucket_name

    "s3.region" = var.aws_region

    "s3.compression.type" = "gzip"

    "storage.class" = "io.confluent.connect.s3.storage.S3Storage"

    "format.class" = "io.confluent.connect.s3.format.json.JsonFormat"

    "flush.size" = "1000"

    "timezone" = "CST6CDT"

    "locale" = "US"

    "path.format" = "YYYYMMdd"

    "partitioner.class" = "io.confluent.connect.storage.partitioner.TimeBasedPartitioner"

    "partition.duration.ms" = "86400000"

    "schema.compatibility" = "NONE"

    "transforms" = "hoist,AddMetadata"

    "transforms.hoist.type" = "org.apache.kafka.connect.transforms.HoistField$Value"

    "transforms.hoist.field" = "content"

    "transforms.AddMetadata.offset.field" = "offset"

    "transforms.AddMetadata.topic.field" = "topic"

    "transforms.AddMetadata.timestamp.field" = "CreateTime"

    "transforms.AddMetadata.type" = "org.apache.kafka.connect.transforms.InsertField$Value"

    "transforms.AddMetadata.partition.field" = "partition"

    "value.converter" = "org.apache.kafka.connect.json.JsonConverter"

    "value.converter.schemas.enable" = "false"

    "timestamp.extractor" = "Wallclock"

    "timestamp.field" = "CreateTime"

    "rotate.schedule.interval.ms" = "300000"

  }

  depends_on = [
    module.msk,
    module.iam,
    module.s3_plugin,
    module.worker_configuration
  ]

}
