# mongo.tf
resource "mongodbatlas_project" "project" {
  org_id = var.atlas_org_id
  name   = var.projectName
}

resource "mongodbatlas_cluster" "mongo" {
  project_id = mongodbatlas_project.project.id
  name       = "${var.projectName}-mongo"

  provider_settings {
    provider_name      = "AWS"
    region_name        = var.aws_region
    instance_size_name = "M10"
  }

  mongo_db_major_version = "6.0"
}

resource "mongodbatlas_database_user" "app_user" {
  project_id    = mongodbatlas_project.project.id
  username      = var.mongo_username
  password      = var.mongo_password
  auth_database = "admin"

  roles {
    role_name     = "readWriteAnyDatabase"
    database_name = "db_payments"
  }
}

# Permite acesso público — igual seu RDS “publicly_accessible = true”
resource "mongodbatlas_project_ip_access_list" "public_access" {
  project_id = mongodbatlas_project.project.id
  cidr_block = "0.0.0.0/0"
  comment    = "Public access (test environment)"
}