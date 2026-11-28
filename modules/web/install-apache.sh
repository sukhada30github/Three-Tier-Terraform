#!/bin/bash
# Web tier bootstrap: installs Apache and forwards /app/ to the internal ALB (app tier)
dnf update -y
dnf install -y httpd
systemctl enable httpd

# IMDSv2 metadata
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 300")
INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)
AZ=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/placement/availability-zone)

# Reverse proxy: /app/ -> internal ALB -> app tier
cat > /etc/httpd/conf.d/app-proxy.conf <<'PROXY'
ProxyPass        "/app/" "http://${app_alb_dns}/"
ProxyPassReverse "/app/" "http://${app_alb_dns}/"
PROXY

cat > /var/www/html/index.html <<HTML
<!DOCTYPE html>
<html>
<head>
  <title>Web Tier</title>
  <style>
    body { font-family: Arial, sans-serif; text-align: center; margin-top: 60px; }
    .card { display: inline-block; padding: 24px 40px; border: 1px solid #ccc; border-radius: 8px; }
  </style>
</head>
<body>
  <div class="card">
    <h1>Web Tier</h1>
    <p>Served by <b>$INSTANCE_ID</b> in <b>$AZ</b></p>
    <p><a href="/app/">Call the App Tier</a></p>
    <small>Created by Sukhada Wagale</small>
  </div>
</body>
</html>
HTML

systemctl start httpd
