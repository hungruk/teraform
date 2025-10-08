# exos/04_module/modules/nginx/outputs.tf

output "container_id" {
  description = "ID du conteneur créé"
  value       = docker_container.nginx.id
}

output "access_url" {
  description = "URL d'accès"
  value       = "http://localhost:${var.external_port}"
}