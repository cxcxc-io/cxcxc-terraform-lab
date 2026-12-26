# 每一步要貼的設定

檔名前面的數字是「單元-步驟」，和影片一樣。

打開檔案後，按檔案內容右上角的複製圖示（滑鼠移上去會顯示 Copy raw file），不要用滑鼠拖選，不然容易漏字。

| 步驟 | 檔案 | 貼到哪裡 |
|---|---|---|
| 1-4 | [1-4-main.tf](1-4-main.tf) | `main.tf`，整份換成這樣 |
| 2-1 | [2-1-variables.tf](2-1-variables.tf) | `variables.tf`（新增） |
| 2-3 | [2-3-outputs.tf](2-3-outputs.tf) | `outputs.tf`（新增） |
| 4-1 | [4-1-event.tf](4-1-event.tf) | `main.tf`，貼在最下面（活動結束會刪掉） |
| 4-5 | [4-5-protect.tf](4-5-protect.tf) | `main.tf`，貼在 `cxcxc-web` 那一段最後一個 `}` 的上一行（練習結束會刪掉） |
| 5-4 | [5-4-main.tf](5-4-main.tf) | `gcp/main.tf`（新增） |
| 5-4 | [5-4-variables.tf](5-4-variables.tf) | `gcp/variables.tf`（新增） |
| 5-4 | [5-4-outputs.tf](5-4-outputs.tf) | `gcp/outputs.tf`（新增） |
| 6-5 | [6-5-imports.tf](6-5-imports.tf) | `gcp/imports.tf`（新增，收完會刪掉） |
| 7-2 | [7-2-backend.tf](7-2-backend.tf) | `gcp/backend.tf`（新增），`PROJECT_ID` 換成自己的專案 ID |
| 8-1 | [8-1-name.txt](8-1-name.txt) | `gcp/main.tf`，只複製第二行，換掉 `cxcxc-web` 的 `name` 那一行 |
| 8-2 | [8-2-test.tfvars](8-2-test.tfvars) | `gcp/test.tfvars`（新增） |

單元五到八在 Cloud Shell 操作。按上方的「開啟編輯器」，再按選單「File」→「Open Folder...」選 `cxcxc-terraform-lab`，就看得到這些檔案。單元九、十不用貼設定。
