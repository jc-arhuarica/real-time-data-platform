resource "aws_security_group" "this" {
  name        = "${var.project_name}-${var.environment}-kafka-client"
  description = "Kafka client access to MSK"
  vpc_id      = var.vpc_id

  egress {
    from_port   = 0
    to_port     = 0
    protocol    = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }

  tags = {
    Name        = "${var.project_name}-${var.environment}-kafka-client-sg"
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}

resource "aws_vpc_security_group_ingress_rule" "ssh" {
  security_group_id = aws_security_group.this.id

  cidr_ipv4   = "0.0.0.0/0"
  from_port   = 22
  to_port     = 22
  ip_protocol = "tcp"
}

resource "aws_vpc_security_group_ingress_rule" "msk_from_client" {
  security_group_id = var.msk_security_group_id

  referenced_security_group_id = aws_security_group.this.id

  from_port   = 9092
  to_port     = 9092
  ip_protocol = "tcp"
}

resource "aws_iam_role" "this" {
  name = "${var.project_name}-${var.environment}-kafka-client"

  assume_role_policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Principal = {
          Service = "ec2.amazonaws.com"
        }

        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy" "this" {
  role = aws_iam_role.this.id

  policy = jsonencode({
    Version = "2012-10-17"

    Statement = [
      {
        Effect = "Allow"

        Action = [
          "kafka:DescribeCluster",
          "kafka:GetBootstrapBrokers"
        ]

        Resource = "*"
      }
    ]
  })
}

resource "aws_iam_instance_profile" "this" {
  name = "${var.project_name}-${var.environment}-kafka-client"

  role = aws_iam_role.this.name
}

resource "aws_instance" "this" {
  ami           = var.ami_id
  instance_type = var.instance_type

  subnet_id = var.subnet_id

  key_name = var.key_name

  vpc_security_group_ids = [
    aws_security_group.this.id
  ]

  associate_public_ip_address = true
  iam_instance_profile = aws_iam_instance_profile.this.name

  user_data = file("${path.module}/user_data.sh")

  tags = {
    Name        = "${var.project_name}-${var.environment}-kafka-client"
    Project     = var.project_name
    Environment = var.environment
    ManagedBy   = "Terraform"
  }
}