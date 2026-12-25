# GitHub Web（個人工具，非官方）

把 github.com 網頁版包裝成 iOS app 的個人小工具：SwiftUI + WKWebView。
**非 GitHub 官方產品，與 GitHub, Inc. 無關**，圖示為自製的程式碼括號圖案，未使用 GitHub 商標。

## 功能

- WKWebView 載入 https://github.com（行動版網頁）
- 登入狀態持久化（cookie 存於 WKWebsiteDataStore.default，重開 app 不用再登）
- 下拉重新整理（pull to refresh）
- 前進 / 後退按鈕 + 邊緣滑動手勢（back/forward gestures）
- 載入進度條（progress bar）
- `target="_blank"` 連結在同視窗開啟；`mailto:` 等非 http(s) 連結交給系統

## 建置與安裝（未簽名 IPA → SideStore）

1. GitHub Actions（macOS runner）用 XcodeGen 產生專案、`xcodebuild` 以 `CODE_SIGNING_ALLOWED=NO` 編譯未簽名 IPA，發布在 prerelease `ipa-latest`。
2. 下載 `GitHubWeb-unsigned.ipa`，用 SideStore 簽名安裝（佔一個免費 Apple ID app 名額，7 天續簽）。
3. 之後改功能：改 Swift → push main → Actions 出新 IPA → SideStore 更新。

## 已知限制

- 本質是網頁版，不是原生 app；介面與功能跟手機瀏覽器開 github.com 相同。
- 不支援推播通知（push notifications）。
- 需要網路連線；離線無法使用。
- iOS 16.0 以上。

## 授權

MIT License，見 [LICENSE](LICENSE)。
