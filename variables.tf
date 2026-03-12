variable "remote_host" {
  description = "L'adresse IP de la VM Debian"
  type        = string
}

variable "ssh_user" {
  description = "Utilisateur pour la connexion SSH"
  type        = string
  default     = "debian"
}

variable "ssh_private_key_path" {
  description = "Chemin vers ta clé privée SSH locale"
  type        = string
  default     = "~/.ssh/id_rsa"
}

variable "docker_image_name" {
  description = "Lien complet de l'image sur GHCR"
  type        = string
  default     = "ghcr.io/alextraterrestre/pacman-react:latest"
}

variable "container_name" {
  description = "Nom du conteneur sur la VM"
  type        = string
  default     = "pacman-app"
}
