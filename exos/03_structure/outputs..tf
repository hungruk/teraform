# exos/03_structure/outputs.tf

output "container_name" {
  description = "Nom du conteneur créé"
  value       = docker_container.nginx.name
}

output "access_url" {
  description = "URL d'accès à Nginx"
  value       = "http://localhost:${var.nginx_port}"
}