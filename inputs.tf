variable "vpc_a_name" {
  description = "VPC Name"
  type        = string
  default     = "vpc-a"
}

variable "vpc_b_name" {
  description = "VPC Name"
  type        = string
  default     = "vpc-b"
}

variable "instance_type" {
  description = "EC2 Instance Type"
  type        = string
  default     = "t3.micro"
}

variable "instance_a_name" {
  description = "EC2 Instance Name"
  type        = string
  default     = "web-server-a"
}

variable "instance_b_name" {
  description = "EC2 Instance Name"
  type        = string
  default     = "web-server-b"
}