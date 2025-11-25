data "mongodbatlas_project" "existing" {
    project_id = mongodbatlas_project.project.id
}

# data.tf
# Pega a VPC existente
data "aws_vpc" "existing_vpc" {
  id = var.vpc_id
}

# Pega todas as subnets dessa VPC
data "aws_subnets" "existing_subnets" {
  filter {
    name   = "vpc-id"
    values = [data.aws_vpc.existing_vpc.id]
  }
}

# Pega o Security Group existente
data "aws_security_group" "existing_sg" {
  id = var.security_group_id
}