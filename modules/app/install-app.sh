#!/bin/bash
# App tier bootstrap: simple Apache app listening on the app port
dnf update -y
dnf install -y httpd
systemctl enable httpd

# Listen on the app port instead of 80
sed -i 's/^Listen 80$/Listen ${app_port}/' /etc/httpd/conf/httpd.conf

# IMDSv2 metadata
TOKEN=$(curl -s -X PUT "http://169.254.169.254/latest/api/token" -H "X-aws-ec2-metadata-token-ttl-seconds: 300")
INSTANCE_ID=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/instance-id)
AZ=$(curl -s -H "X-aws-ec2-metadata-token: $TOKEN" http://169.254.169.254/latest/meta-data/placement/availability-zone)

# Health check page for the internal ALB
echo "OK" > /var/www/html/health.html

cat > /var/www/html/index.html <<HTML
<!DOCTYPE html>
<html>
<head>
  <title>App Tier</title>
  <style>
    body { font-family: Arial, sans-serif; text-align: center; margin-top: 60px; }
    .card { display: inline-block; padding: 24px 40px; border: 1px solid #ccc; border-radius: 8px; }
  </style>
</head>
<body>
  <div class="card">
    <h1>App Tier</h1>
    <p>Served by <b>$INSTANCE_ID</b> in <b>$AZ</b></p>
    <p>Database endpoint: <b>${db_endpoint}</b></p>
    <p><a href="/">Back to Web Tier</a></p>
    <small>Created by Sukhada Wagale</small>
  </div>
</body>
</html>
HTML

systemctl start httpd
