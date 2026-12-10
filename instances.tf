# __generated__ by Terraform
# Please review these resources and move them into your main configuration files.

# __generated__ by Terraform
resource "aws_instance" "sonar" {
  ami                                  = "ami-02254f23edf01d2b6"
  associate_public_ip_address          = true
  availability_zone                    = "ap-south-1b"
  disable_api_stop                     = false
  disable_api_termination              = false
  ebs_optimized                        = false
  force_destroy                        = false
  get_password_data                    = false
  hibernation                          = false
  host_id                              = ""
  iam_instance_profile                 = ""
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t2.medium"
  ipv6_addresses                       = []
  key_name                             = "devsecopsdemo"
  monitoring                           = false
  placement_group                      = ""
  placement_partition_number           = 0
  private_ip                           = "172.31.8.181"
  region                               = "ap-south-1"
  secondary_private_ips                = []
  security_groups                      = ["devsecops-sonar-sg"]
  source_dest_check                    = true
  subnet_id                            = "subnet-0f75ee904e543a1ad"
  tags = {
    Name = "devsecops-sonar-sg"
  }
  tenancy                     = "default"
  user_data                   = null
  user_data_replace_on_change = null
  volume_tags                 = null
  vpc_security_group_ids      = ["sg-0f07e584978e144d3"]
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }
  cpu_options {
    core_count            = 2
    threads_per_core      = 1
  }
  credit_specification {
    cpu_credits = "standard"
  }
  enclave_options {
    enabled = false
  }
  launch_template {
    id      = "lt-0acbf49266298be35"
    version = "1"
  }
  maintenance_options {
    auto_recovery = "default"
  }
  metadata_options {
    http_endpoint               = "enabled"
    http_protocol_ipv6          = "disabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }
  private_dns_name_options {
    enable_resource_name_dns_a_record    = false
    enable_resource_name_dns_aaaa_record = false
    hostname_type                        = "ip-name"
  }
  root_block_device {
    delete_on_termination = true
    encrypted             = false
    iops                  = 3000
    kms_key_id            = ""
    tags                  = {}
    throughput            = 125
    volume_size           = 30
    volume_type           = "gp3"
  }
}

# __generated__ by Terraform
resource "aws_instance" "jenkins" {
  ami                                  = "ami-02254f23edf01d2b6"
  associate_public_ip_address          = true
  availability_zone                    = "ap-south-1b"
  disable_api_stop                     = false
  disable_api_termination              = false
  ebs_optimized                        = false
  force_destroy                        = false
  get_password_data                    = false
  hibernation                          = false
  host_id                              = ""
  iam_instance_profile                 = ""
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t2.small"
  ipv6_addresses                       = []
  key_name                             = "devsecopsdemo"
  monitoring                           = false
  placement_group                      = ""
  placement_partition_number           = 0
  private_ip                           = "172.31.4.213"
  region                               = "ap-south-1"
  secondary_private_ips                = []
  security_groups                      = ["launch-wizard-1"]
  source_dest_check                    = true
  subnet_id                            = "subnet-0f75ee904e543a1ad"
  tags = {
    Name = "devsecops-jenkins"
  }
  tenancy                     = "default"
  user_data                   = null
  user_data_replace_on_change = null
  volume_tags                 = null
  vpc_security_group_ids      = ["sg-05734cdefb52c762e"]
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }
  cpu_options {
    core_count            = 1
    threads_per_core      = 1
  }
  credit_specification {
    cpu_credits = "standard"
  }
  enclave_options {
    enabled = false
  }
  maintenance_options {
    auto_recovery = "default"
  }
  metadata_options {
    http_endpoint               = "enabled"
    http_protocol_ipv6          = "disabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }
  private_dns_name_options {
    enable_resource_name_dns_a_record    = true
    enable_resource_name_dns_aaaa_record = false
    hostname_type                        = "ip-name"
  }
  root_block_device {
    delete_on_termination = true
    encrypted             = false
    iops                  = 3000
    kms_key_id            = ""
    tags                  = {}
    throughput            = 125
    volume_size           = 20
    volume_type           = "gp3"
  }
}

# __generated__ by Terraform
resource "aws_instance" "build" {
  ami                                  = "ami-02254f23edf01d2b6"
  associate_public_ip_address          = true
  availability_zone                    = "ap-south-1b"
  disable_api_stop                     = false
  disable_api_termination              = false
  ebs_optimized                        = false
  force_destroy                        = false
  get_password_data                    = false
  hibernation                          = false
  host_id                              = ""
  iam_instance_profile                 = aws_iam_instance_profile.build.name
  instance_initiated_shutdown_behavior = "stop"
  instance_type                        = "t2.medium"
  ipv6_addresses                       = []
  key_name                             = "devsecopsdemo"
  monitoring                           = false
  placement_group                      = ""
  placement_partition_number           = 0
  private_ip                           = "172.31.2.155"
  region                               = "ap-south-1"
  secondary_private_ips                = []
  security_groups                      = ["devsecops_sg"]
  source_dest_check                    = true
  subnet_id                            = "subnet-0f75ee904e543a1ad"
  tags = {
    Name = "devsecops-build-sg"
  }
  tenancy                     = "default"
  user_data                   = null
  user_data_replace_on_change = null
  volume_tags                 = null
  vpc_security_group_ids      = ["sg-076731ff4957ea049"]
  capacity_reservation_specification {
    capacity_reservation_preference = "open"
  }
  cpu_options {
    core_count            = 2
    threads_per_core      = 1
  }
  credit_specification {
    cpu_credits = "standard"
  }
  enclave_options {
    enabled = false
  }
  launch_template {
    id      = "lt-0acbf49266298be35"
    version = "1"
  }
  maintenance_options {
    auto_recovery = "default"
  }
  metadata_options {
    http_endpoint               = "enabled"
    http_protocol_ipv6          = "disabled"
    http_put_response_hop_limit = 2
    http_tokens                 = "required"
    instance_metadata_tags      = "disabled"
  }
  private_dns_name_options {
    enable_resource_name_dns_a_record    = false
    enable_resource_name_dns_aaaa_record = false
    hostname_type                        = "ip-name"
  }
  root_block_device {
    delete_on_termination = true
    encrypted             = false
    iops                  = 3000
    kms_key_id            = ""
    tags                  = {}
    throughput            = 125
    volume_size           = 30
    volume_type           = "gp3"
  }
}
