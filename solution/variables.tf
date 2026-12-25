# 常改的值集中放在這裡
variable "notice" {
  description = "網站上的公告文字"
  type        = string
  default     = "本週六網站維護"
}

variable "web_port" {
  description = "從外面打開網站用的埠"
  type        = number
  default     = 8080
}
