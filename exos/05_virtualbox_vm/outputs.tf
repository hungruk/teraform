output "vm_name" {
  value = virtualbox_vm.test.name
}

output "vm_status" {
  value = virtualbox_vm.test.status
}

output "vm_ip" {
  value = "Configurer le réseau pour obtenir l'IP"
}
