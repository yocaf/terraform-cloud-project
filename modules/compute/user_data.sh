#!/bin/bash
dnf install -y nginx git

# Application de test : jeu 2048 (licence MIT)
git clone --depth 1 https://github.com/gabrielecirulli/2048.git /tmp/app
rm -rf /tmp/app/.git
cp -r /tmp/app/. /usr/share/nginx/html/

# Page d'information pour verifier la repartition de charge
TOKEN=$(curl -sX PUT http://169.254.169.254/latest/api/token -H "X-aws-ec2-metadata-token-ttl-seconds: 300")
META=http://169.254.169.254/latest/meta-data
ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" $META/instance-id)
AZ=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" $META/placement/availability-zone)
echo "<h1>Terraform Cloud Project</h1><p>Host: $(hostname)</p><p>Instance: $ID</p><p>Zone: $AZ</p>" > /usr/share/nginx/html/info.html

systemctl enable --now nginx
