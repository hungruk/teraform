# exos/04_module/modules/nginx/variables.tf

variable "container_name" {
  description = "Nom du conteneur"
  type        = string
}

variable "external_port" {
  description = "Port externe"
  type        = number
}

variable "image_name" {
  description = "Nom de l'image Docker"
  type        = string
  default     = "nginx:latest"
}