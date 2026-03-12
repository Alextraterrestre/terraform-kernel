terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "2.25.0"
    }
  }
}

provider "docker" {
  host = "ssh://${var.ssh_user}@${var.remote_host}:22"
  ssh_opts = ["-i", var.ssh_private_key_path]
}

# ON SUPPRIME la ressource docker_image qui pose problème

resource "docker_container" "pacman_container" {
  # On utilise le nom de l'image directement (ex: ghcr.io/...)
  # Au lieu de docker_image.pacman_image.image_id
  image = var.docker_image_name 
  name  = var.container_name

  ports {
    internal = 3000
    external = 80
  }

  restart = "always"
}