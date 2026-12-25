
# 容器：活動頁，活動結束就收掉
resource "docker_container" "event" {
  name  = "cxcxc-event"
  image = docker_image.nginx.image_id

  env = ["NOTICE=週年慶活動報名中"]

  command = ["sh", "-c", "echo \"<meta charset=utf-8><h1>cxcxc-event</h1><p>$NOTICE</p>\" > /usr/share/nginx/html/index.html; exec nginx -g 'daemon off;'"]

  ports {
    internal = 80
    external = 8081
  }
}
