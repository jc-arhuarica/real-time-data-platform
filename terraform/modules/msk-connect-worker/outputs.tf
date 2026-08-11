output "arn" {
  value = aws_mskconnect_worker_configuration.this.arn
}

output "latest_revision" {
  value = aws_mskconnect_worker_configuration.this.latest_revision
}