<p>
  <img src="https://raw.githubusercontent.com/yu-ken0207/local-ai-helper/main/docs/images/admin-main-en.png" height="300" alt="Admin page with one paired phone and Ollama running">
  <img src="https://raw.githubusercontent.com/yu-ken0207/local-ai-helper/main/docs/images/admin-pair-en.png" height="300" alt="Pairing a new phone with a QR code or a 6-digit code">
</p>

## Downloads

| Computer | File |
|---|---|
| Windows 10 / 11 (64-bit) | `local-ai-helper-VERSION-windows-amd64.zip` |
| Linux, Intel or AMD (x86-64) | `local-ai-helper-VERSION-linux-amd64.tar.gz` |
| Linux, ARM (ARM64) | `local-ai-helper-VERSION-linux-arm64.tar.gz` |

The files are in **Assets** below. Other versions: [all releases](https://github.com/yu-ken0207/local-ai-helper/releases).

macOS is not supported yet.

**How to start**

1. Unzip it into a folder you will keep (for example your Documents folder). The helper starts at login from that location, so moving it later means opening it again from the new place.
2. Windows: double-click `local-ai-helper.exe`. Linux: run `./local-ai-helper`.
3. The admin page opens in your browser. Click **Pair a New Phone** and scan the QR code with the [Local AI](https://github.com/yu-ken0207/local-chat) app.

**The files are not code-signed.** Windows may show "Windows protected your PC": click **More info**, then **Run anyway**. Some antivirus software may flag or delete the file.

Check a download: `sha256sum -c SHA256SUMS.txt --ignore-missing` (Linux) or `Get-FileHash <file>` (Windows PowerShell), and compare with `SHA256SUMS.txt`.

---

<p>
  <img src="https://raw.githubusercontent.com/yu-ken0207/local-ai-helper/main/docs/images/admin-main-zh.png" height="300" alt="管理頁：已配對一支手機，Ollama 運作中">
  <img src="https://raw.githubusercontent.com/yu-ken0207/local-ai-helper/main/docs/images/admin-pair-zh.png" height="300" alt="配對新手機：掃 QR code 或輸入 6 位數配對碼">
</p>

## 下載

| 電腦 | 檔案 |
|---|---|
| Windows 10／11（64 位元） | `local-ai-helper-VERSION-windows-amd64.zip` |
| Linux，Intel 或 AMD（x86-64） | `local-ai-helper-VERSION-linux-amd64.tar.gz` |
| Linux，ARM（ARM64） | `local-ai-helper-VERSION-linux-arm64.tar.gz` |

檔案在下方的 **Assets**。其他版本：[所有版本](https://github.com/yu-ken0207/local-ai-helper/releases)。

還不支援 macOS。

**怎麼開始**

1. 解壓縮到一個會一直留著的資料夾（例如「文件」）。小幫手開機時會從這個位置自動打開，之後搬到別處，要從新位置再打開一次。
2. Windows：點兩下 `local-ai-helper.exe`。Linux：執行 `./local-ai-helper`。
3. 瀏覽器會打開管理頁。按「配對新手機」，用 [Local AI](https://github.com/yu-ken0207/local-chat) App 掃 QR code。

**檔案沒有程式碼簽章。** Windows 可能顯示「Windows 已保護您的電腦」，按「其他資訊」再按「仍要執行」。有些防毒軟體可能把它當成可疑程式或直接刪掉。

檢查下載的檔案：Linux 用 `sha256sum -c SHA256SUMS.txt --ignore-missing`，Windows 在 PowerShell 用 `Get-FileHash <檔名>`，跟 `SHA256SUMS.txt` 比對。
