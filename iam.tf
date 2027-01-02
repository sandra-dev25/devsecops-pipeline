# Jenkins Build Agent IAM Role
resource "aws_iam_role" "build" {
  name                 = "devsecops-build-role"
  description          = "Systems Manager and scoped workload access for Jenkins Build Agent"
  max_session_duration = 3600

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })

  tags = {
    Project = "DevSecOps"
  }
}

# Jenkins Controller and SonarQube IAM Role
resource "aws_iam_role" "server" {
  name                 = "devsecops-server-role"
  description          = "Systems Manager access for Jenkins and SonarQube servers"
  max_session_duration = 3600

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect    = "Allow"
      Principal = { Service = "ec2.amazonaws.com" }
      Action    = "sts:AssumeRole"
    }]
  })

  tags = {
    Project = "DevSecOps"
  }
}

# SSM access for Build Agent
resource "aws_iam_role_policy_attachment" "build_ssm" {
  role       = aws_iam_role.build.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# SSM access for Jenkins and SonarQube
resource "aws_iam_role_policy_attachment" "server_ssm" {
  role       = aws_iam_role.server.name
  policy_arn = "arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Scoped Docker Hub secret access
resource "aws_iam_role_policy" "build_dockerhub_read" {
  name = "read-devsecops-dockerhub-secret"
  role = aws_iam_role.build.name

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [{
      Effect   = "Allow"
      Action   = "secretsmanager:GetSecretValue"
      Resource = aws_secretsmanager_secret.dockerhub.arn
    }]
  })
}

# Build Agent Instance Profile
resource "aws_iam_instance_profile" "build" {
  name = "devsecops-build-role"
  role = aws_iam_role.build.name
}

# Jenkins and SonarQube Instance Profile
resource "aws_iam_instance_profile" "server" {
  name = "devsecops-server-role"
  role = aws_iam_role.server.name
}
