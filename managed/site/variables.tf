variable "project_id" {
  description = "GCP 專案 ID"
  type        = string
}

variable "notice" {
  description = "網站上的公告文字"
  type        = string
  default     = "報名延長到週五"
}
