# exos/04_module/main.tf

terraform {
  required_providers {
    docker = {
      source = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {
  host = "npipe:////./pipe/docker_engine"
}

# Premier conteneur Nginx
module "nginx_server_1" {
  source         = "./modules/nginx"
  container_name = "nginx-server-1"
  external_port  = 8081
  image_name     = "nginx:latest"
}

# Deuxième conteneur Nginx
module "nginx_server_2" {
  source         = "./modules/nginx"
  container_name = "nginx-server-2"
  external_port  = 8082
  image_name     = "nginx:alpine"
}

# Troisième conteneur Nginx (pour l'exercice 4.2)
module "nginx_server_3" {
  source        = "./modules/nginx"
  container_name = "nginx-server-3"
  external_port  = 8083
  image_name     = "nginx:stable"
}