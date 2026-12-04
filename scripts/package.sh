#!/bin/bash
# 編出執行檔，打包成 Release 下載檔放到 dist/release/：
# Windows 用 .zip、Linux 用 .tar.gz（保留執行權限），每包附 LICENSE 與 README，另外產生 SHA256SUMS.txt。
set -euo pipefail
cd "$(dirname "$0")/.."
VERSION="${VERSION:-$(git describe --tags --always --dirty 2>/dev/null || echo dev)}"
export VERSION
scripts/build.sh >/dev/null

out=dist/release
stage=dist/stage
rm -rf "$out" "$stage"
mkdir -p "$out"
for target in windows-amd64 linux-amd64 linux-arm64; do
  name="local-ai-helper-$VERSION-$target"
  mkdir -p "$stage/$name"
  cp LICENSE README.md README.zh-TW.md "$stage/$name/"
  if [ "${target%%-*}" = windows ]; then
    cp "dist/local-ai-helper-$target.exe" "$stage/$name/local-ai-helper.exe"
    # -X：不存檔案擁有者等額外資訊
    (cd "$stage" && zip -qrX "../release/$name.zip" "$name")
  else
    cp "dist/local-ai-helper-$target" "$stage/$name/local-ai-helper"
    chmod 755 "$stage/$name/local-ai-helper"
    # 不寫入編譯者的帳號名稱
    tar -C "$stage" --owner=0 --group=0 --numeric-owner -czf "$out/$name.tar.gz" "$name"
  fi
done
rm -rf "$stage"
(cd "$out" && sha256sum -- * > SHA256SUMS.txt)
ls -1 "$out"
