variable "project_name" {
  type = string
}

variable "environment" {
  type = string
}
  description = "Enable CloudWatch alarms"
  type        = bool
  default     = false
}

variable "create_sns_topic" {
  description = "Create SNS topic for alarm notifications"
  type        = bool
  default     = false
}

variable "existing_sns_topic_arn" {
  description = "Existing SNS topic ARN (used if create_sns_topic = false)"
  type        = string
  default     = ""
}

variable "alarm_email" {
  description = "Email address for SNS alarm notifications"
  type        = string
  default     = ""
}

variable "msk_cluster_name" {
  description = "MSK cluster name used for alarm dimensions"
  type        = string
  default     = ""
}

variable "msk_consumer_group_id" {
  description = "MSK consumer group ID used for lag alarm dimension"
  type        = string
  default     = ""
}

# MSK lag
variable "alarm_msk_lag_threshold" {
  type    = number
  default = 1000
}
variable "alarm_msk_lag_period_seconds" {
  type    = number
  default = 300
}
variable "alarm_msk_lag_evaluation_periods" {
  type    = number
  default = 3
}

# MSK CPU
variable "alarm_msk_cpu_threshold" {
  type    = number
  default = 70
}
variable "alarm_msk_cpu_period_seconds" {
  type    = number
  default = 300
}
variable "alarm_msk_cpu_evaluation_periods" {
  type    = number
  default = 3
}

# MSK disk
variable "alarm_msk_disk_threshold" {
  type    = number
  default = 75
}
variable "alarm_msk_disk_period_seconds" {
  type    = number
  default = 300
}
variable "alarm_msk_disk_evaluation_periods" {
  type    = number
  default = 3
}

# Lambda error rate
variable "lambda_function_name" {
  description = "Lambda function name to monitor (leave empty to skip)"
  type        = string
  default     = ""
}
variable "alarm_lambda_error_rate_threshold" {
  type    = number
  default = 1
}
variable "alarm_lambda_error_rate_period_seconds" {
  type    = number
  default = 300
}
variable "alarm_lambda_error_rate_evaluation_periods" {
  type    = number
  default = 1
}

# Snowflake COPY lag (custom metric)
variable "snowflake_copy_lag_alarm_enabled" {
  description = "Enable Snowflake COPY lag alarm (requires a custom CloudWatch metric)"
  type        = bool
  default     = false
}
variable "snowflake_copy_lag_metric_namespace" {
  type    = string
  default = ""
}
variable "snowflake_copy_lag_metric_name" {
  type    = string
  default = ""
}
variable "snowflake_copy_lag_metric_dimensions" {
  type    = map(string)
  default = {}
}
variable "alarm_snowflake_copy_lag_threshold_minutes" {
  type    = number
  default = 30
}
variable "alarm_snowflake_copy_lag_period_seconds" {
  type    = number
  default = 300
}
variable "alarm_snowflake_copy_lag_evaluation_periods" {
  type    = number
  default = 1
}