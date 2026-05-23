variable "vpc_cidr"{
 description = "CIDR block for VPC"
 type        = string
}
variable "public_subnet_cidr"{
 description = "CIDR block for Public Subnet"
 type        = string
}
variable "private_subnet_cidr"{
 description = "CIDR block for Private Subnet"
 type        = string
}
variable "instance_type"{
 description = "Instance Type for worker"
 type        = string
}
variable "key_name"{
 description = "Key-Pair for SSH"
 type        = string
}
variable "ami_id"{
 description = "AMI ID for EC2 Instance"
 type        = string
}
variable "project_name" {
  description = "Project name for resource tagging"
  type        = string
}