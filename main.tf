terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "~> 3.0.1"
    }
  }
}

provider "docker" {
  # For Windows/Mac, this is usually enough. 
  # For Linux, you might need: host = "unix:///var/run/docker.sock"
  #host = "unix:///var/run/docker.sock"
  host = "unix:///var/folders/z8/v94wh2_x6d5_ldbc2s87pkfc0000gn/T/podman/podman-machine-default-api.sock"
}

# Pull the OpenClaw image
resource "docker_image" "openclaw" {
  name         = "fourplayers/openclaw:latest"
  keep_locally = true
}

# Create a volume for persistent configuration
resource "docker_volume" "openclaw_config" {
  name = "openclaw_config"
}

# Run the OpenClaw container
resource "docker_container" "openclaw" {
  name  = "openclaw_gateway"
  image = docker_image.openclaw.image_id

  ports {
    internal = 18789
    external = 18789
  }

  env = [
    "OPENCLAW_GATEWAY_CONTROLUI_ALLOWINSECUREAUTH=true",
    "OPENCLAW_AUTH_CHOICE=password",
    "OPENCLAW_GATEWAY_PASSWORD=${var.openclaw_gateway_password}",
    "GEMINI_API_KEY=${var.gemini_api_key}",
    "OPENCLAW_PRIMARY_MODEL=google/gemini-2.5-flash", #unused?
    "OPENCLAW_MODEL=google/gemini-2.5-flash",
    "TELEGRAM_BOT_TOKEN=${var.telegram_bot_token}"
  ]

  volumes {
    volume_name    = docker_volume.openclaw_config.name
    container_path = "/app/config"
  }

  # Restart policy ensures it stays up
  restart = "unless-stopped"
}

output "dashboard_url" {
  value = "http://localhost:${var.openclaw_port}"
}