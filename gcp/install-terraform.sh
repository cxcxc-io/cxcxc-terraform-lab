#!/usr/bin/env bash
# 在 Cloud Shell 安裝 Terraform，版本跟前半一樣
# 裝在自己的家目錄，下次打開 Cloud Shell 還在
set -euo pipefail

VERSION=1.17.3
FILE="terraform_${VERSION}_linux_amd64.zip"
URL="https://releases.hashicorp.com/terraform/${VERSION}"

WORK=$(mktemp -d)
trap 'rm -rf "$WORK"' EXIT
cd "$WORK"

# 下載，再核對官方公布的校驗碼，確認檔案沒有被換過
curl -fsSLO "${URL}/${FILE}"
curl -fsSL "${URL}/terraform_${VERSION}_SHA256SUMS" | grep " ${FILE}\$" | sha256sum -c -

mkdir -p "$HOME/bin"
unzip -oq "$FILE" terraform -d "$HOME/bin"

# 讓終端機優先用剛裝好的這一個
LINE='export PATH="$HOME/bin:$PATH"'
grep -qxF "$LINE" "$HOME/.bashrc" || echo "$LINE" >> "$HOME/.bashrc"

"$HOME/bin/terraform" version | head -1
echo "安裝完成。請再打一次：source ~/.bashrc"
