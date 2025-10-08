# exos/04_module/outputs.tf

output "server1_url" {
  description = "URL du premier serveur"
  value       = module.nginx_server_1.access_url
}

output "server2_url" {
  description = "URL du deuxième serveur"
  value       = module.nginx_server_2.access_url
}
output "server3_url" {
  description = "URL du troisième serveur"
  value       = module.nginx_server_3.access_url
}