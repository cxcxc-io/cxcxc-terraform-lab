# 要用哪些外掛，版本固定，換誰來做都一樣
terraform {
  required_providers {
    docker = {
      source  = "kreuzwerker/docker"
      version = "4.7.0"
    }
  }
}

# 用 Docker 外掛，管這台 Codespace 上的 Docker
provider "docker" {}

# 映像檔：官方 nginx
resource "docker_image" "nginx" {
  name         = "nginx:1.30.9-alpine"
  keep_locally = true # destroy 時留著映像檔，下次不用重新下載
}

# 容器：公司網站
resource "docker_container" "web" {
  name  = "cxcxc-web"
  image = docker_image.nginx.image_id

  # 公告文字
  env = ["NOTICE=${var.notice}"]

  # 啟動時把公告寫進網頁，再開啟 nginx
  command = ["sh", "-c", "echo \"<meta charset=utf-8><h1>cxcxc-web</h1><p>$NOTICE</p>\" > /usr/share/nginx/html/index.html; exec nginx -g 'daemon off;'"]

  ports {
    internal = 80           # 容器裡的 nginx
    external = var.web_port # 從外面打開網站用的埠
  }
}
