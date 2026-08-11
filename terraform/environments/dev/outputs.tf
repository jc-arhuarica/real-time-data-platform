output "bootstrap_brokers" {

  value = module.msk.bootstrap_brokers

}

output "security_group_id" {

  value = module.msk.security_group_id

}

output "vpc_id" {
  value = module.network.vpc_id
}

output "private_subnet_ids" {
  value = module.network.private_subnet_ids
}

output "public_subnet_ids" {
  value = module.network.public_subnet_ids
}

output "bucket_name" {

  value = module.s3.bucket_name

}

output "bucket_arn" {

  value = module.s3.bucket_arn

}

output "cluster_arn" {
  value = module.msk.cluster_arn
}