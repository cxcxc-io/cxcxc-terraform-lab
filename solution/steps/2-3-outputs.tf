# apply 完要顯示的結果
output "web_url" {
  description = "網站的網址"
  value       = "http://localhost:${var.web_port}"
}
