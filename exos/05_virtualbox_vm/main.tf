# exos/05_virtualbox_vm/main.tf

terraform {
  required_providers {
    virtualbox = {
      source  = "terra-farm/virtualbox"
      version = "0.2.2-alpha.1"
    }
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5.0"
    }
  }
}


provider "virtualbox" {
  # Aucune configuration requise pour VirtualBox local
  #delay = 10  # Délai en secondes entre les opérations
}

resource "virtualbox_vm" "test" {
  name   = "ubuntu-vm-terraform"
  
  # Chemin relatif - le fichier doit être dans le même dossier
  image  = "C:/Users/seddi/terraform/Projet-Git-Groupe-4/exos/05_virtualbox_vm/jammy-server-cloudimg-amd64-vagrant.box"
  
  cpus   = 1
  memory = "1024"

  network_adapter {
    type   = "nat"
    device = "IntelPro1000MTDesktop"
  }
}