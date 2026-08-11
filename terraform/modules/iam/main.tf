data "aws_caller_identity" "current" {}

resource "aws_iam_role" "msk_connect" {

  name = "${var.project_name}-${var.environment}-msk-connect"

  assume_role_policy = jsonencode({

    Version = "2012-10-17"

    Statement = [

      {

        Effect = "Allow"

        Principal = {

          Service = "kafkaconnect.amazonaws.com"

        }

        Action = "sts:AssumeRole"



      }

    ]

  })

}

resource "aws_iam_policy" "msk_connect" {

  name = "${var.project_name}-${var.environment}-msk-connect"

  policy = jsonencode({

    Version = "2012-10-17"

    Statement = [

      {

        Effect = "Allow"

        Action = [

          "s3:*"

        ]

        Resource = [

          var.bucket_arn,

          "${var.bucket_arn}/*"

        ]

      },

      {

        Effect = "Allow"

        Action = [

          "logs:*"

        ]

        Resource = "*"

      },

      {
        Effect = "Allow"
        Action = [
            "ec2:CreateNetworkInterface",
            "ec2:DeleteNetworkInterface",
            "ec2:DescribeNetworkInterfaces",
            "ec2:DescribeSubnets",
            "ec2:DescribeSecurityGroups",
            "ec2:DescribeVpcs",
            "ec2:DescribeAvailabilityZones",
            "ec2:CreateNetworkInterfacePermission",
            "ec2:DescribeRouteTables",
            "ec2:DescribeVpcEndpoints"
        ]
        Resource = "*"
      },

      {
        Effect = "Allow"

        Action = [
            "kafka-cluster:Connect",
            "kafka-cluster:DescribeCluster",
            "kafka-cluster:DescribeClusterDynamicConfiguration",

            "kafka-cluster:ReadData",
            "kafka-cluster:WriteData",

            "kafka-cluster:CreateTopic",
            "kafka-cluster:DescribeTopic",
            "kafka-cluster:DescribeTopicDynamicConfiguration",

            "kafka-cluster:AlterGroup",
            "kafka-cluster:DescribeGroup"
        ]

        Resource = "*"
      },
      {
        Effect = "Allow"

        Action = [
            "kafka:DescribeCluster",
            "kafka:GetBootstrapBrokers",
            "kafka:ListClusters"
        ]

        Resource = "*"
      }

    ]

  })

}

resource "aws_iam_role_policy_attachment" "this" {

  role = aws_iam_role.msk_connect.name

  policy_arn = aws_iam_policy.msk_connect.arn

}

resource "aws_iam_role_policy_attachment" "msk_full_access" {
  role       = aws_iam_role.msk_connect.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonMSKFullAccess"
}

resource "aws_iam_role_policy_attachment" "s3_full_access" {
  role       = aws_iam_role.msk_connect.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonS3FullAccess"
}