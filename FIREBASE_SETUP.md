# Firebase セットアップ手順

## 1. Firebase Console での作業

### プロジェクト作成
1. [Firebase Console](https://console.firebase.google.com/) にアクセス
2. 「プロジェクトを作成」をクリック
3. プロジェクト名: `LifeTracker`
4. Google Analytics: 無効にする（任意）
5. 「プロジェクトを作成」

### iOSアプリの追加
1. プロジェクト概要で「iOS アプリを追加」
2. iOS Bundle ID: `com.yourname.LifeTracker` (適宜変更)
3. アプリのニックネーム: `LifeTracker`
4. App Store ID: 空欄でOK
5. 「アプリを登録」

### GoogleService-Info.plist のダウンロード
1. 「GoogleService-Info.plist をダウンロード」
2. ダウンロードしたファイルをXcodeプロジェクトのルートに配置
3. Xcodeでファイルを選択し、Target に「LifeTracker」が含まれていることを確認

## 2. Firebase サービスの有効化

### Authentication の設定
1. Firebase Console > Authentication
2. 「始める」をクリック
3. Sign-in method タブ
4. 「メール/パスワード」を選択
5. 「有効にする」にチェック
6. 「保存」

### Firestore Database の設定
1. Firebase Console > Firestore Database
2. 「データベースの作成」
3. 「テストモードで開始」を選択
4. ロケーション: asia-northeast1 (東京) を推奨
5. 「完了」

## 3. セキュリティルールの設定（後で設定）
```javascript
// Firestore セキュリティルール（ステップ3で設定）
rules_version = '2';
service cloud.firestore {
  match /databases/{database}/documents {
    // ユーザー認証済みの場合のみ、自分のデータにアクセス可能
    match /users/{userId}/events/{eventId} {
      allow read, write: if request.auth != null && request.auth.uid == userId;
    }
  }
}
```

## 注意事項
- GoogleService-Info.plist は絶対に Git にコミットしない
- .gitignore に既に追加済み
- 本番環境では適切なセキュリティルールを設定する