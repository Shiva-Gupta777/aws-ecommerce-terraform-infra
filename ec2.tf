resource "aws_instance" "app" {
  count = 2

  ami                    = var.ec2_ami
  instance_type          = var.ec2_instance_type
  subnet_id              = aws_subnet.private[count.index].id
  vpc_security_group_ids = [aws_security_group.ec2.id]

  # User data runs on first boot — installs your application
  user_data = <<-EOF
    #!/bin/bash
    yum update -y
    yum install -y httpd
    systemctl start httpd
    systemctl enable httpd
    echo "<h1>App Server ${count.index + 1}</h1>" > /var/www/html/index.html
  EOF

  tags = {
    Name      = "${var.project_name}-app-server-${count.index + 1}" // count.index + 1 isliye — index 0 se start hota hai lekin naam app-server-1 chahiye, app-server-0 nahi.
    Role      = "application"
    ManagedBy = "terraform"
  }
}