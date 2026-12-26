output "web_url" {
  description = "網站的網址"
  value       = google_cloud_run_v2_service.web.uri
}
