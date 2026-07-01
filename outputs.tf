output "vpc_id" {
  description = "VPC ID"
  value       = aws_vpc.main.id
}

output "alb_dns_name" {
  description = "DNS name to access the application"
  value       = aws_lb.main.dns_name
}

output "ec2_private_ips" {
  description = "Private IPs of EC2 app servers"
  value       = aws_instance.app[*].private_ip
}

output "rds_endpoint" {
  description = "RDS connection endpoint"
  value       = aws_db_instance.mysql.endpoint
  sensitive   = true
}





