terraform {
  backend "gcs" {
    bucket = "cxcxc-tfstate-你的專案ID"
    prefix = "cxcxc-web"
  }
}
