cat > setup.sh <<'EOF'
#!/usr/bin/env bash
set -euo pipefail

sudo apt-get update
sudo apt-get install -y openjdk-21-jdk git maven docker.io wget gnupg

sudo systemctl enable --now docker
sudo usermod -aG docker ubuntu

sudo install -d -m 0755 /etc/apt/keyrings
wget -qO - https://aquasecurity.github.io/trivy-repo/deb/public.key \
  | gpg --dearmor \
  | sudo tee /etc/apt/keyrings/trivy.gpg >/dev/null

echo 'deb [signed-by=/etc/apt/keyrings/trivy.gpg] https://aquasecurity.github.io/trivy-repo/deb generic main' \
  | sudo tee /etc/apt/sources.list.d/trivy.list >/dev/null

sudo apt-get update
sudo apt-get install -y trivy

java -version
mvn -version
docker --version
trivy --version
EOF

bash setup.sh
