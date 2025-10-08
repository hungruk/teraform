variable "vm_name" {
  description = "Nom de la machine virtuelle"
  type        = string
  default     = "ubuntu-vm-terraform"
}

variable "vm_memory" {
  description = "Mémoire de la VM en MB"
  type        = number
  default     = 2048
}

variable "vm_cpus" {
  description = "Nombre de CPUs"
  type        = number
  default     = 2
}