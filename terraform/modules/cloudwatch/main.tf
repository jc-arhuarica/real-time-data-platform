resource "aws_cloudwatch_log_group" "msk_connect" {

  name = "/aws/msk-connect/${var.project_name}-${var.environment}"

  retention_in_days = 14

  tags = {
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }

}