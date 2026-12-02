terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = " ~> 4.2"
    }
  }
}
provider "docker" {}

# Flask App Image
resource "docker_image" "flask" {
  name = "flask-app:latest"
  build {
    context    = path.module
    dockerfile = "flask.Dockerfile"
  }
}
# Nginx Reverse Proxy Image
resource "docker_image" "nginx" {
  name = "reverse-proxy:latest"
  build {
    context    = path.module
    dockerfile = "nginx.Dockerfile"
  }
}
# Custom Network
resource "docker_network" "app-nginx-network" {
  name = "app-nginx-network"
}
# Docker Container for Flask App
resource "docker_container" "flask" {
  name  = "flask-app"
  image = docker_image.flask.image_id

  networks_advanced {
    name = docker_network.app-nginx-network.name
  }
  # Bind mound to retain app data
  volumes {
    host_path      = abspath("${path.module}/data")
    container_path = "/app/data"
  }
}
# Docker Container for Nginx Reverse Proxy
resource "docker_container" "nginx" {
  name  = "reverse-proxy-container"
  image = docker_image.nginx.image_id

  # Port Mapping
  ports {
    ip       = var.host_ip
    internal = 80
    external = var.external_port
  }

  # Bind mound Nginx configuration
  volumes {
    host_path      = abspath("${path.module}/reverse-proxy.conf")
    container_path = "/etc/nginx/conf.d/default.conf"
    read_only      = true
  }

  volumes {
    host_path      = abspath("${path.module}/maintenance/maintenance.html")
    container_path = "/usr/share/nginx/html/maintenance.html"
    read_only      = true
  }

  networks_advanced {
    name = docker_network.app-nginx-network.name
  }
}
