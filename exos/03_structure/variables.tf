# exos/03_structure/variables.tf

variable "nginx_port" {
  description = "Port externe pour le conteneur Nginx"
  type        = number
  default     = 8080
}

variable "container_name" {
  description = "Nom du conteneur"
  type        = string
  default     = "nginx-structured"
}

variable "nginx_image" {
  description = "Image Docker à utiliser"
  type        = string
  default     = "nginx:latest"
}