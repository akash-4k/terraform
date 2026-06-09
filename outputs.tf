output "vpc_a_id" {
  value = module.vpc_a.vpc_id
}

output "vpc_b_id" {
  value = module.vpc_b.vpc_id
}

output "vpc_a_cidr" {
  value = module.vpc_a.vpc_cidr_block
}

output "vpc_b_cidr" {
  value = module.vpc_b.vpc_cidr_block
}







output "public_a_subnets" {
  value = aws_subnet.public_a[*].id
}

output "private_a_subnets" {
  value = aws_subnet.private_a[*].id
}

output "public_b_subnets" {
  value = aws_subnet.public_b[*].id
}

output "private_b_subnets" {
  value = aws_subnet.private_b[*].id
}






output "ec2_a_id" {
  value = aws_instance.web_a.id
}

output "ec2_b_id" {
  value = aws_instance.web_b.id
}

output "ec2_a_public_ip" {
  value = aws_instance.web_a.public_ip
}

output "ec2_b_public_ip" {
  value = aws_instance.web_b.public_ip
}

output "ec2_a_private_ip" {
  value = aws_instance.web_a.private_ip
}

output "ec2_b_private_ip" {
  value = aws_instance.web_b.private_ip
}