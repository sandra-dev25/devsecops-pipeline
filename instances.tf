# Jenkins Controller
resource "aws_instance" "jenkins" {
  ami                    = "ami-0f65bf021ed19be40"
  instance_type          = "t3.small"
  subnet_id              = "subnet-091aa4d9306828f27"
  vpc_security_group_ids = ["sg-0a83063882529c5e0"]

  associate_public_ip_address = true
  private_ip                  = "172.31.1.243"
  iam_instance_profile        = aws_iam_instance_profile.server.name
  ebs_optimized               = true

  instance_initiated_shutdown_behavior = "stop"

  credit_specification {
    cpu_credits = "unlimited"
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
    http_protocol_ipv6          = "disabled"
    instance_metadata_tags      = "disabled"
  }

  private_dns_name_options {
    hostname_type                        = "ip-name"
    enable_resource_name_dns_a_record    = true
    enable_resource_name_dns_aaaa_record = false
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 20
    encrypted             = true
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
  }

  tags = {
    Name    = "devsecops-jenkins"
    Project = "DevSecOps"
  }
}

# Jenkins Build Agent
resource "aws_instance" "build" {
  ami                    = "ami-0f65bf021ed19be40"
  instance_type          = "t3.medium"
  subnet_id              = "subnet-091aa4d9306828f27"
  vpc_security_group_ids = ["sg-0f24854b66df81d9d"]

  associate_public_ip_address = true
  private_ip                  = "172.31.2.245"
  iam_instance_profile        = aws_iam_instance_profile.build.name
  ebs_optimized               = true

  instance_initiated_shutdown_behavior = "stop"

  credit_specification {
    cpu_credits = "unlimited"
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
    http_protocol_ipv6          = "disabled"
    instance_metadata_tags      = "disabled"
  }

  private_dns_name_options {
    hostname_type                        = "ip-name"
    enable_resource_name_dns_a_record    = true
    enable_resource_name_dns_aaaa_record = false
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 30
    encrypted             = true
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
  }

  tags = {
    Name = "devsecops-build"
  }
}

# SonarQube Server
resource "aws_instance" "sonar" {
  ami                    = "ami-0f65bf021ed19be40"
  instance_type          = "t3.medium"
  subnet_id              = "subnet-091aa4d9306828f27"
  vpc_security_group_ids = ["sg-09501378d391a0306"]

  associate_public_ip_address = true
  private_ip                  = "172.31.0.98"
  iam_instance_profile        = aws_iam_instance_profile.server.name
  ebs_optimized               = true

  instance_initiated_shutdown_behavior = "stop"

  credit_specification {
    cpu_credits = "unlimited"
  }

  metadata_options {
    http_endpoint               = "enabled"
    http_tokens                 = "required"
    http_put_response_hop_limit = 2
    http_protocol_ipv6          = "disabled"
    instance_metadata_tags      = "disabled"
  }

  private_dns_name_options {
    hostname_type                        = "ip-name"
    enable_resource_name_dns_a_record    = true
    enable_resource_name_dns_aaaa_record = false
  }

  root_block_device {
    volume_type           = "gp3"
    volume_size           = 40
    encrypted             = true
    delete_on_termination = true
    iops                  = 3000
    throughput            = 125
  }

  tags = {
    Name = "devsecops-sonarqube"
  }
}
