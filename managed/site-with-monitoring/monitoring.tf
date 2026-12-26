# 斷線檢查：每分鐘從外面連一次網站，看打不打得開
resource "google_monitoring_uptime_check_config" "web" {
  display_name = "cxcxc-web 打得開嗎"
  period       = "60s"
  timeout      = "10s"

  http_check {
    path         = "/"
    port         = 443
    use_ssl      = true
    validate_ssl = true
  }

  monitored_resource {
    type = "uptime_url"
    labels = {
      project_id = var.project_id
      host       = trimprefix(google_cloud_run_v2_service.web.uri, "https://")
    }
  }
}

# 通知寄到哪裡
resource "google_monitoring_notification_channel" "email" {
  display_name = "cxcxc-web 通知信箱"
  type         = "email"
  labels = {
    email_address = var.alert_email
  }
}

# 警報：超過一個地點連不上，就寄信
resource "google_monitoring_alert_policy" "down" {
  display_name          = "cxcxc-web 打不開"
  combiner              = "OR"
  notification_channels = [google_monitoring_notification_channel.email.id]

  conditions {
    display_name = "cxcxc-web 打不開"
    condition_threshold {
      filter          = "metric.type=\"monitoring.googleapis.com/uptime_check/check_passed\" AND metric.label.check_id=\"${google_monitoring_uptime_check_config.web.uptime_check_id}\" AND resource.type=\"uptime_url\""
      comparison      = "COMPARISON_GT"
      threshold_value = 1
      duration        = "60s"

      aggregations {
        alignment_period     = "1200s"
        per_series_aligner   = "ALIGN_NEXT_OLDER"
        cross_series_reducer = "REDUCE_COUNT_FALSE"
        group_by_fields      = ["resource.label.*"]
      }
    }
  }
}
