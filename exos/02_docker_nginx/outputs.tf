# exos/02_docker_nginx/outputs.tf

output "container_name" {
  description = "Nom du conteneur Nginx créé"
  value       = docker_container.nginx.name
}

output "container_id" {
  description = "ID du conteneur Nginx"
  value       = docker_container.nginx.id
}

output "nginx_image" {
  description = "Image Docker utilisée"
  value       = docker_image.nginx.name
}

output "access_url" {
  description = "URL d'accès à Nginx"
  value       = "http://localhost:${var.nginx_port}"
}

output "internal_port" {
  description = "Port interne du conteneur"
  value       = 80
}

output "external_port" {
  description = "Port externe mappé"
  value       = var.nginx_port
}
