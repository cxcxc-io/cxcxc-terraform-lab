
  # 保護正式網站：用 Terraform 刪它會被擋下來
  lifecycle {
    prevent_destroy = true
  }
