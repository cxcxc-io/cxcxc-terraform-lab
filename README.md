# cxcxc-terraform-lab

雲育鏈「Terraform 在 GCP 上的實踐：從本地 Docker 到雲端」課程的練習環境。

公司網站 cxcxc-web 只有一位工程師知道怎麼開起來。這門課把網站的環境寫成 Terraform 設定，換誰來都建得出一樣的，改之前先看會動到什麼，有人手動改過也找得出來。

目前放的是前半：在 Codespaces 裡用 Terraform 管 Docker，不用雲端帳號。

## 開始

1. 按右上角 **Use this template** → **Create a new repository**，建立你自己的 repo。
2. 在你的 repo 按 **Code** → **Codespaces** → **Create codespace on main**。第一次大約等 3 分鐘，系統會裝好 Docker 和 Terraform。
3. 如果跳出「您是否信任此資料夾中檔案的作者？」，按 **信任資料夾並繼續**，終端機才會打開。
4. 在終端機確認兩個工具都能用：

   ```
   docker version
   terraform version
   ```

   Terraform 要是 1.17.3。

5. 跟著影片，把設定寫進 `main.tf`。
6. 網站跑起來之後，到下方的「連接埠」分頁，打開 8080，就會看到網站。

## 資料夾

| 位置 | 內容 |
|---|---|
| `main.tf` | 環境設定，一開始是空的，跟著影片一段一段加 |
| `.devcontainer/` | Codespace 的環境設定，不用改 |
| `solution/` | 前半做完的樣子，卡住時對照用 |
| `solution/steps/` | 每一步要貼的設定，照單元編號排好，從這裡複製 |

`terraform.tfstate` 是 Terraform 自己產生的狀態檔，裡面可能有敏感內容，已經設定不進 Git。

## 卡住時

打開 `solution/` 對照自己哪裡不一樣。想直接換成做完的樣子（會蓋掉你自己的設定）：

```
cp solution/*.tf .
terraform init
terraform plan
```

用完記得收乾淨：

```
terraform destroy
```
