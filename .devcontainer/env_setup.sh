#!/bin/bash
set -e

echo "=================================================="
echo "Setting up Data Engineering Environment"
echo "=================================================="

WORKSPACE_DIR=$(pwd)

#
# System Dependencies
#
echo "---------------- Fixing Broken Repositories ----------------"

# Remove problematic Yarn repo if it exists
sudo rm -f /etc/apt/sources.list.d/yarn.list

# Remove old yarn gpg key if exists
sudo apt-key del 62D54FD4003F6525 2>/dev/null || true

echo "---------------- Install System Dependencies ----------------"

sudo apt-get clean
sudo apt-get update

sudo apt-get install -y \
    curl \
    unzip \
    wget \
    gnupg \
    apt-transport-https \
    ca-certificates \
    lsb-release

#
# Install Terraform
#
echo "---------------- Installing Terraform ----------------"

TERRAFORM_VERSION="1.9.8"
TF_ZIP="/tmp/terraform.zip"

wget -q \
  "https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip" \
  -O "$TF_ZIP"

unzip -o "$TF_ZIP" -d /tmp

sudo mv /tmp/terraform /usr/local/bin/terraform
sudo chmod +x /usr/local/bin/terraform

terraform -version

rm -f "$TF_ZIP"

#
# Install AWS CLI v2
#
echo "---------------- Installing AWS CLI ----------------"

curl "https://awscli.amazonaws.com/awscli-exe-linux-x86_64.zip" \
    -o "/tmp/awscliv2.zip"

unzip -o /tmp/awscliv2.zip -d /tmp

sudo /tmp/aws/install --update

aws --version

rm -rf /tmp/aws
rm -f /tmp/awscliv2.zip

#
# Python Environment
#
echo "---------------- Install Python Requirements ----------------"

if [ ! -d ".venv" ]; then
    python3 -m venv .venv
fi

source .venv/bin/activate

python -m pip install --upgrade pip
pip install -r requirements.txt

#
# DBT Setup
#
echo "---------------- DBT Setup ----------------"

mkdir -p "$HOME/.dbt"

cp .devcontainer/samples/profiles.yml "$HOME/.dbt/profiles.yml"

DBT_PROJECT_DIR=${1:-"./models_dbt"}

dbt deps --project-dir "$DBT_PROJECT_DIR"

#
# Auto-load .env
#
echo "---------------- Configure Environment ----------------"

if ! grep -q "source.*.env" "$HOME/.bashrc"; then
cat <<EOF >> "$HOME/.bashrc"

# Auto-load project .env
if [ -f ${WORKSPACE_DIR}/.env ]; then
    set -a
    source ${WORKSPACE_DIR}/.env
    set +a
fi
EOF
fi

echo "=================================================="
echo "Environment setup complete"
echo "Rebuild container or run:"
echo "source ~/.bashrc"
echo "=================================================="