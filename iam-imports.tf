# Build Agent IAM Role
import {
  to = aws_iam_role.build
  id = "devsecops-build-role"
}

# Shared Jenkins and SonarQube IAM Role
import {
  to = aws_iam_role.server
  id = "devsecops-server-role"
}

# Build Agent Instance Profile
import {
  to = aws_iam_instance_profile.build
  id = "devsecops-build-role"
}

# Shared Server Instance Profile
import {
  to = aws_iam_instance_profile.server
  id = "devsecops-server-role"
}

# Build Agent SSM Policy Attachment
import {
  to = aws_iam_role_policy_attachment.build_ssm
  id = "devsecops-build-role/arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}

# Shared Server SSM Policy Attachment
import {
  to = aws_iam_role_policy_attachment.server_ssm
  id = "devsecops-server-role/arn:aws:iam::aws:policy/AmazonSSMManagedInstanceCore"
}
