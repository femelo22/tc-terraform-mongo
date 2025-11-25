output "MONGO_DATASOURCE_URL" {
    sensitive = true
    value = "mongodb+srv://${var.mongo_username}:${var.mongo_password}@${mongodbatlas_cluster.this.connection_strings[0].standard_srv}/${var.mongo_database}?retryWrites=true&w=majority"
}


output "MONGO_DATABASE" {
    value = var.mongo_database
}


output "MONGO_DATASOURCE_USERNAME" {
    value = var.mongo_username
}


output "MONGO_DATASOURCE_PASSWORD" {
    value = var.mongo_password
    sensitive = true
}