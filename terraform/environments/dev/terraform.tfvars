project_name = "real-time-data-platform"

environment = "dev"

aws_region = "us-east-1"

vpc_cidr = "10.0.0.0/16"

kafka_version = "3.9.x"

kafka_node_count = 3

kafka_instance_type = "kafka.t3.small"

ebs_volume_size = 10

kafka_default_replication_factor = 2

kafka_num_partitions = 3

ebs_provisioned_throughput_enabled = false

ebs_provisioned_volume_throughput = 250

kafka_client_ami_id = "ami-04581fbf744a7d11f"

kafka_client_instance_type = "t2.micro"

kafka_client_key_name = "my-keypair"

sqlserver_user = "CHANGE_ME"

sqlserver_password = "CHANGE_ME"

plugin_bucket_name = "project-rt-plugins"