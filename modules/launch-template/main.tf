data "aws_ami" "al2023" {
  most_recent = true
  owners      = ["amazon"]

  filter {
    name   = "name"
    values = ["al2023-ami-*x86_64*"]
  }
}

resource "aws_launch_template" "this" {
  name_prefix   = "${var.project}-lt-"
  image_id      = data.aws_ami.al2023.id
  instance_type = var.instance_type
  key_name      = var.key_name

  vpc_security_group_ids = [var.security_group_id]

  iam_instance_profile {
    name = var.instance_profile_name
  }

  user_data = base64encode(<<-EOT
    #!/bin/bash
    set -eux

    exec > /var/log/user-data.log 2>&1

    dnf -y update
    dnf -y install nginx awscli jq mysql

    systemctl enable --now nginx

    cat > /usr/share/nginx/html/index.html <<'HTML'
    <!doctype html><html><head><meta charset="utf-8"><title>Hello</title></head>
    <body style="font-family:sans-serif">
      <h1>Hello from Laila</h1>
      <p>Date: $(date)</p>
    </body></html>
    HTML

    # Fetch DB credentials from Secrets Manager
    SECRET_JSON=$(aws secretsmanager get-secret-value \
      --secret-id "${var.db_secret_name}" \
      --region "${var.region}" \
      --query SecretString --output text)

    DB_USER=$(echo "$SECRET_JSON" | jq -r .username)
    DB_PASS=$(echo "$SECRET_JSON" | jq -r .password)
    DB_HOST=$(echo "$SECRET_JSON" | jq -r .host)
    DB_NAME=$(echo "$SECRET_JSON" | jq -r .dbname)

    # Create table if not exists, then insert a test row
    mysql -h "$DB_HOST" -u"$DB_USER" -p"$DB_PASS" -e "CREATE DATABASE IF NOT EXISTS \\\`$DB_NAME\\\`;" || { echo "Failed to create database"; exit 1; }
    mysql -h "$DB_HOST" -u"$DB_USER" -p"$DB_PASS" "$DB_NAME" -e "
      CREATE TABLE IF NOT EXISTS users (
        id INT AUTO_INCREMENT PRIMARY KEY,
        name VARCHAR(100),
        created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
      );
      INSERT INTO users (name) VALUES ('Hello from $(hostname) at ' NOW());
    " || { echo "Failed to create table or insert row"; exit 1; }

    # Upload test file to S3
    echo "Test file uploaded from $(hostname) at $(date)" > /home/ec2-user/testfile.txt
    aws s3 cp /home/ec2-user/testfile.txt s3://vois-laila-uploads-bucket/testfile.txt || { echo "Failed to upload to S3"; exit 1; }
    EOT
  )

  tag_specifications {
    resource_type = "instance"
    tags          = { Name = "${var.project}-web" }
  }
}