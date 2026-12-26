terraform {
  required_providers {
    google = {
      source  = "hashicorp/google"
      version = "8.12.0"
    }
  }
}

provider "google" {
  project = var.project_id
  region  = "asia-east1" # 台灣
}

resource "google_cloud_run_v2_service" "web" {
  name     = "cxcxc-web"
  location = "asia-east1"

  deletion_protection  = false # 練習用，才刪得掉
  invoker_iam_disabled = true  # 不用登入，客人直接打得開

  scaling {
    max_instance_count = 1 # 最多開一個，控制費用
  }

  template {
    containers {
      image = "docker.io/library/nginx:1.30.9-alpine"
      args  = ["sh", "-c", "echo \"<meta charset=utf-8><h1>cxcxc-web</h1><p>$NOTICE</p>\" > /usr/share/nginx/html/index.html; exec nginx -g 'daemon off;'"]

      ports {
        container_port = 80
      }

      env {
        name  = "NOTICE"
        value = var.notice
      }
    }
  }
}
