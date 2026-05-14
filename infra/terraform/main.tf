terraform {
  required_version = ">= 1.6.0"

  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0"
    }
  }
}

provider "docker" {}

resource "docker_image" "library_app" {
  name = "flask-library-system:terraform"

  build {
    context = "../.."
  }
}

resource "docker_container" "library_app" {
  name  = "flask-library-system"
  image = docker_image.library_app.image_id

  ports {
    internal = 5000
    external = var.host_port
  }

  env = [
    "SECRET_KEY=${var.secret_key}",
    "DATABASE_URL=sqlite:////app/instance/library.db"
  ]
}
