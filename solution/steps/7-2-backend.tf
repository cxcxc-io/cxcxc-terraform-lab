terraform {
  backend "gcs" {
    bucket = "cxcxc-tfstate-PROJECT_ID"
    prefix = "cxcxc-web"
  }
}
