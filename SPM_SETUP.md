# Swift Package Manager セットアップ手順

## Xcode での Firebase SDK 追加

### 1. Package Dependencies の追加
1. Xcodeプロジェクトを開く
2. Project Navigator でプロジェクト名（LifeTracker）を選択
3. 「Package Dependencies」タブを選択
4. 「+」ボタンをクリック
5. 以下のURLを入力:
   ```
   https://github.com/firebase/firebase-ios-sdk
   ```
6. 「Add Package」をクリック
7. バージョン: 「Up to Next Major Version」で最新（10.18.0以降）を選択
8. 「Add Package」をクリック

### 2. 必要なライブラリの選択
以下の3つのライブラリを選択してターゲット「LifeTracker」に追加：

- ✅ **FirebaseAuth** - ユーザー認証用
- ✅ **FirebaseFirestore** - データベース用  
- ✅ **FirebaseFirestoreSwift** - SwiftとFirestoreの連携用

### 3. App.swift の設定
Firebase を初期化するため、以下のコードを追加：

```swift
import FirebaseCore

// AppDelegate の configure() で Firebase.configure() を呼び出す
```

## 注意事項
- ネットワーク環境によってはダウンロードに時間がかかる場合があります
- エラーが発生した場合は、Xcodeを再起動してから再実行してください
- Package Dependencies はプロジェクトファイル（.xcodeproj）に保存されます