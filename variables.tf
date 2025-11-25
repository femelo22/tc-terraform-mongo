# ID da VPC
variable "vpc_id" {
  description = "ID da VPC existente usada pelo EKS e RDS"
  type        = string
}
# ID do Security Group (EKS ou compartilhado)
variable "security_group_id" {
  description = "ID do Security Group existente (EKS ou MySQL)"
  type        = string
}

variable "atlas_public_key" {
    type = string
    sensitive = true
}


variable "atlas_private_key" {
    type = string
    sensitive = true
}


variable "atlas_org_id" {
    type = string
}


variable "project_name" {
    type = string
    default = "tf-mongo"
}


variable "cluster_name" {
    type = string
    default = "cluster-tf"
}


variable "aws_region" {
    type = string
    default = "US_EAST_1"
}


variable "mongo_username" {
    type = string
}


variable "mongo_password" {
    type = string
    sensitive = true
}


variable "mongo_database" {
    type = string
    default = "db_payments"
}