locals {

  debezium_connector_config = {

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

  s3_connector_config = {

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

}