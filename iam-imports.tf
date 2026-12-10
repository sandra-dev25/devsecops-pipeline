import {
  to = aws_iam_role.build
  id = "devsecops-build-role"
}

import {
  to = aws_iam_role_policy.build_dockerhub_read
  id = "devsecops-build-role:read-devsecops-dockerhub-secret"
}

import {
  to = aws_iam_instance_profile.build
  id = "devsecops-build-role"
}
