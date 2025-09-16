# LifeTracker 📱

**最後にいつ、何をしたか**を記録・追跡するライフログアプリ

![iOS](https://img.shields.io/badge/iOS-17.0%2B-blue)
![Swift](https://img.shields.io/badge/Swift-5.9-orange)
![SwiftUI](https://img.shields.io/badge/SwiftUI-5.0-green)
![Firebase](https://img.shields.io/badge/Firebase-10.18%2B-yellow)
![CI/CD](https://img.shields.io/badge/CI%2FCD-GitHub%20Actions-brightgreen)

## 🎯 概要

LifeTrackerは、日常的な活動やタスクの実行頻度を追跡するiOSアプリです。「最後にいつジムに行ったか？」「いつ友人と会ったか？」といった疑問に答え、生活習慣の改善をサポートします。

## ✨ 主要機能

- 🔐 **ユーザー認証**: Firebase Authenticationによる安全なログイン
- ☁️ **クラウド同期**: Firestoreによるリアルタイムデータ同期
- 📊 **イベント管理**: カテゴリ別のイベント記録・追跡
- ⏱️ **時間追跡**: 最後の実行からの経過時間を自動計算
- 📱 **ネイティブUI**: SwiftUIによる直感的なユーザーインターフェース
- 🔄 **オフライン対応**: ローカルキャッシュによる offline-first 体験

## 🛠️ 技術スタック

### フロントエンド
- **Swift 5.9**
- **SwiftUI**: モダンなUI フレームワーク
- **iOS 17.0+**: 最新の iOS 機能を活用

### バックエンド
- **Firebase Authentication**: ユーザー認証
- **Firestore Database**: NoSQL クラウドデータベース
- **Firebase SDK 10.18+**: iOS SDK

### 開発・運用
- **Xcode 15.2+**: 統合開発環境
- **Swift Package Manager**: 依存関係管理
- **GitHub Actions**: CI/CD パイプライン
- **Git**: バージョン管理

## 🚀 セットアップ

### 1. プロジェクトのクローン
```bash
git clone https://github.com/yourusername/LifeTracker.git
cd LifeTracker
```

### 2. Firebaseプロジェクトの設定
1. [Firebase Console](https://console.firebase.google.com/) でプロジェクトを作成
2. iOS アプリを追加（Bundle ID: `com.yourname.LifeTracker`）
3. `GoogleService-Info.plist` をダウンロードし、Xcodeプロジェクトに追加
4. Authentication で「メール/パスワード」を有効化
5. Firestore Database を作成

詳細は [`FIREBASE_SETUP.md`](FIREBASE_SETUP.md) を参照してください。

### 3. Xcode でのプロジェクト設定
1. `LifeTracker.xcodeproj` を Xcode で開く
2. Swift Package Manager で Firebase SDK を追加:
   ```
   https://github.com/firebase/firebase-ios-sdk
   ```
3. 必要なライブラリを選択:
   - `FirebaseAuth`
   - `FirebaseFirestore`
   - `FirebaseFirestoreSwift`

### 4. ビルドと実行
1. iOS シミュレータを選択
2. `⌘ + R` でビルド・実行

## 📋 使用方法

### 基本操作
1. **アカウント作成**: メールアドレスとパスワードで新規登録
2. **イベント追加**: 右上の「+」ボタンから新しいイベントを作成
3. **実行記録**: イベントを左スワイプして「実行」をタップ
4. **削除**: イベントを右スワイプして「削除」をタップ

### カテゴリ
- 🔵 **一般**: 日常的な活動
- ❤️ **健康**: 運動、健康管理
- 💼 **仕事**: 業務関連
- 🎮 **趣味**: 娯楽、学習
- 👥 **社交**: 人との交流
- 🏠 **家事**: 家庭内の作業

## 🏗️ アーキテクチャ

```
LifeTracker/
├── Models/
│   └── FirestoreEvent.swift          # データモデル
├── Services/
│   ├── AuthenticationService.swift   # 認証管理
│   └── FirestoreService.swift       # データベース操作
├── Views/
│   ├── Authentication/              # 認証関連UI
│   ├── ContentView.swift           # メイン画面
│   ├── FirestoreEventRowView.swift # イベント表示
│   └── FirestoreAddEventView.swift # イベント追加
└── LifeTrackerApp.swift            # アプリエントリーポイント
```

### データ構造 (Firestore)
```
users/{userId}/events/{eventId}
├── name: String
├── lastExecutedDate: Timestamp
├── category: String
├── notes: String
├── createdDate: Timestamp
└── userId: String
```

## 🔄 CI/CD

GitHub Actions による自動化されたワークフロー:

- **📦 継続的インテグレーション**: `main` ブランチへのプッシュで自動ビルド・テスト
- **🔍 プルリクエスト検証**: コードスタイル、構文チェック、セキュリティ検証
- **🚀 リリースビルド**: タグ作成時の自動リリースビルド

## 🤝 コントリビューション

1. このリポジトリをフォーク
2. フィーチャーブランチを作成 (`git checkout -b feature/amazing-feature`)
3. 変更をコミット (`git commit -m 'Add amazing feature'`)
4. ブランチにプッシュ (`git push origin feature/amazing-feature`)
5. プルリクエストを作成

## 📝 ライセンス

このプロジェクトは MIT ライセンスの下で公開されています。詳細は [LICENSE](LICENSE) ファイルを参照してください。

## 🙏 謝辞

- [Firebase](https://firebase.google.com/) - バックエンドサービス
- [SwiftUI](https://developer.apple.com/swiftui/) - UIフレームワーク
- [GitHub Actions](https://github.com/features/actions) - CI/CD プラットフォーム

---

**🤖 Generated with [Claude Code](https://claude.ai/code)**