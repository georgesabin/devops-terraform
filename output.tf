output "ec2_public_ip" {
  description = "IP-ul public al serverului Ubuntu"
  value       = aws_instance.main.public_ip
}