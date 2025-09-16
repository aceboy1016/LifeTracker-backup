# LifeTracker ビルド手順

## 必要な作業

### 1. Xcodeプロジェクト作成
```bash
# 現在のディレクトリ: /Users/aceboy/LifeTracker
# 以下の設定でXcodeプロジェクトを作成してください
```

- Product Name: LifeTracker  
- Interface: SwiftUI
- Language: Swift  
- Bundle Identifier: com.yourname.LifeTracker
- Minimum Deployments: iOS 17.0
- Use Core Data: チェックしない

### 2. ファイル構成確認
プロジェクト作成後、以下のファイル構成になるように整理：

```
LifeTracker.xcodeproj/
LifeTracker/
├── LifeTrackerApp.swift
├── Models/
│   └── Event.swift
└── Views/
    ├── ContentView.swift
    ├── EventRowView.swift
    └── AddEventView.swift
```

### 3. 動作テスト項目
- [ ] アプリが起動する
- [ ] 「+」ボタンでイベント追加画面が開く  
- [ ] イベント名、カテゴリ、メモを入力して保存できる
- [ ] 一覧画面にイベントが表示される
- [ ] 経過時間が正しく表示される
- [ ] 左スワイプで「実行」ボタンが表示される
- [ ] 右スワイプで「削除」ボタンが表示される
- [ ] 「実行」で最終実行日時が更新される
- [ ] 「削除」でイベントが削除される

### 4. 次のステップ
動作確認完了後、ステップ2（Firebase導入）に進む準備完了。