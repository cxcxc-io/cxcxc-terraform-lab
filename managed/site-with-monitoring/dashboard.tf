# 儀表板：把想知道的事放在同一個畫面
locals {
  run = "resource.type=\"cloud_run_revision\" AND resource.label.service_name=\"${google_cloud_run_v2_service.web.name}\""

  charts = [
    {
      title   = "打得開嗎（成功的比例）"
      filter  = "metric.type=\"monitoring.googleapis.com/uptime_check/check_passed\" AND metric.label.check_id=\"${google_monitoring_uptime_check_config.web.uptime_check_id}\" AND resource.type=\"uptime_url\""
      aligner = "ALIGN_FRACTION_TRUE"
      reducer = "REDUCE_MEAN"
    },
    {
      title   = "有多少人在用（請求數）"
      filter  = "metric.type=\"run.googleapis.com/request_count\" AND ${local.run}"
      aligner = "ALIGN_RATE"
      reducer = "REDUCE_SUM"
    },
    {
      title   = "有沒有出錯（4xx、5xx）"
      filter  = "metric.type=\"run.googleapis.com/request_count\" AND metric.label.response_code_class=one_of(\"4xx\",\"5xx\") AND ${local.run}"
      aligner = "ALIGN_RATE"
      reducer = "REDUCE_SUM"
    },
    {
      title   = "開得快不快（95% 的請求在幾毫秒內）"
      filter  = "metric.type=\"run.googleapis.com/request_latencies\" AND ${local.run}"
      aligner = "ALIGN_PERCENTILE_95"
      reducer = "REDUCE_MAX"
    },
    {
      title   = "有沒有開太多（執行中的個數）"
      filter  = "metric.type=\"run.googleapis.com/container/instance_count\" AND ${local.run}"
      aligner = "ALIGN_MAX"
      reducer = "REDUCE_SUM"
    },
  ]
}

resource "google_monitoring_dashboard" "web" {
  dashboard_json = jsonencode({
    displayName = "cxcxc-web 網站狀況"
    gridLayout = {
      columns = 2
      widgets = [for c in local.charts : {
        title = c.title
        xyChart = {
          dataSets = [{
            plotType = "LINE"
            timeSeriesQuery = {
              timeSeriesFilter = {
                filter = c.filter
                aggregation = {
                  alignmentPeriod    = "60s"
                  perSeriesAligner   = c.aligner
                  crossSeriesReducer = c.reducer
                }
              }
            }
          }]
        }
      }]
    }
  })
}
