# cxcxc-terraform-lab

雲育鏈「Terraform 在 GCP 上的實踐：從本地 Docker 到雲端」課程的練習環境。

公司網站 cxcxc-web 只有一位工程師知道怎麼開起來。這門課把網站的環境寫成 Terraform 設定，換誰來都建得出一樣的，改之前先看會動到什麼，有人手動改過也找得出來。

前半在 Codespaces 裡用 Terraform 管 Docker，不用雲端帳號。後半在 Google Cloud Shell，把同一個網站放上 GCP。

## 前半：Codespaces

1. 按右上角 **Use this template** → **Create a new repository**，建立你自己的 repo。
2. 在你的 repo 按 **Code** → **Codespaces** → **Create codespace on main**。第一次大約等 3 分鐘，系統會裝好 Docker 和 Terraform。
3. 如果跳出「您是否信任此資料夾中檔案的作者？」，按 **信任資料並繼續**，終端機才會打開。
4. 在終端機確認兩個工具都能用：

   ```
   docker version
   terraform version
   ```

   Terraform 要是 1.17.3。

5. 跟著影片，把設定寫進 `main.tf`。
6. 網站跑起來之後，到下方的「連接埠」分頁，打開 8080，就會看到網站。

## 後半：Cloud Shell

需要一個練習用的 GCP 專案，而且已經連到帳單帳戶。課程用量很小，做完照單元八全部刪掉。

1. 在 Google Cloud 主控台選好專案，按右上角的 Cloud Shell 圖示。跳出授權視窗時，先看右上角的頭像是不是自己的帳號，再按「授權」。
2. 下載練習檔，安裝跟前半同一版的 Terraform：

   ```
   git clone https://github.com/cxcxc-io/cxcxc-terraform-lab
   cd cxcxc-terraform-lab
   bash gcp/install-terraform.sh
   source ~/.bashrc
   terraform version
   ```

   要是 1.17.3。Cloud Shell 沒有內建 Terraform；安裝在家目錄，下次打開還在。

3. 按 Cloud Shell 上方的「開啟編輯器」，再按選單「File」→「Open Folder...」選 `cxcxc-terraform-lab`，跟著影片在 `gcp` 資料夾寫設定。

## 單元九、十：交給 GCP 代管與監控

這兩個單元都在 Google Cloud 主控台用滑鼠操作，不用下載練習檔。建立部署作業時填：

| 欄位 | 單元九 | 單元十 |
|---|---|---|
| Git 存放區 | `https://github.com/cxcxc-io/cxcxc-terraform-lab` | 同左 |
| Git 目錄 | `managed/site` | `managed/site-with-monitoring` |

輸入值直接打字，不用加引號。做完把部署作業刪掉，網站和監控會一起刪除。

## 資料夾

| 位置 | 內容 |
|---|---|
| `main.tf` | 環境設定，一開始是空的，跟著影片一段一段加 |
| `.devcontainer/` | Codespace 的環境設定，不用改 |
| `gcp/` | 後半的設定寫在這裡，一開始只有安裝腳本 |
| `managed/` | 單元九、十給 GCP 代管用的設定，不用改 |
| `solution/` | 前半做完的樣子，卡住時對照用 |
| `solution/gcp/` | 後半做完的樣子，`backend.tf` 的 `PROJECT_ID` 要換成自己的專案 ID |
| `solution/steps/` | 每一步要貼的設定，照單元編號排好，從這裡複製 |

`terraform.tfstate` 是 Terraform 自己產生的狀態檔，裡面可能有敏感內容，已經設定不進 Git。後半放專案 ID 的 `terraform.tfvars` 也一樣。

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

後半還要刪掉放狀態檔的值區，順序是先 destroy，再刪值區：

```
gcloud storage rm --recursive gs://cxcxc-tfstate-$GOOGLE_CLOUD_PROJECT
```
