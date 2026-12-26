variable "project_id" {
  description = "GCP 專案 ID"
  type        = string
}

variable "region" {
  description = "放在哪個區域"
  type        = string
  default     = "asia-east1"
}

variable "notice" {
  description = "網站上的公告文字"
  type        = string
  default     = "報名延長到週五"
}
