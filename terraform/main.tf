terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.5"
    }
  }
}

provider "local" {}

# Створення структури каталогів проєкту
resource "local_file" "folders" {
  for_each = toset(["deploy", "configs", "logs"])

  filename = "${path.module}/${each.value}/.gitkeep"
  content  = ""
}

# Створення конфігураційного JSON-файлу
resource "local_file" "app_config" {
  filename = "${path.module}/configs/app_config.json"

  content = jsonencode({
    project_name = var.project_name
    version      = var.project_version
    author       = var.author
  })
}
