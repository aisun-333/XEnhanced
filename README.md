# XEnhanced

**日本語** | [English](README.en.md)

X の iOS / iPadOS クライアント向けの非公式 UI 拡張プロジェクトです。

[![Version](https://img.shields.io/badge/version-1.0.0-blue)](../../releases)
[![License](https://img.shields.io/badge/license-GPL--3.0-blue)](LICENSE)

## 主な機能

- iPad の PC 風レイアウト、固定サイドバー、右カラムの幅調整
- 投稿詳細のスプリットビュー（PC 風レイアウトとは独立した設定）
- 純正レイアウトでは投稿詳細を開いたときのみ右カラムを使用
- プロフィールアイコンのサイズ調整（既定 48pt）、文字サイズ・テーマ・アクセントの変更
- メディア保存、動画プレイヤー、投稿の画像化、リンク変換
- 純正の複数画像表示を維持するための互換処理
- Grok 翻訳との互換処理、プロモーション項目の表示フィルター
- 設定のバックアップ・復元

## 対応環境

開発対象は X 12.49 系、iOS / iPadOS の arm64 環境です。ホストアプリの内部 API に依存するため、すべてのバージョン・端末での動作は保証しません。翻訳や広告の表示制御は実機での確認が必要です。

## 既知の不具合

- **DM（ダイレクトメッセージ）が開けません。** 一部の環境では正しいパスコードを入力しても暗号鍵の回復に失敗し、DMを閲覧できません。現バージョンでは未解決です。DMの認証・暗号化を無効にするものではありません。
- Grok翻訳と広告の表示フィルターは、X本体のバージョンやサーバー側の設定によって動作が異なる可能性があります。

## ビルド

macOS と Xcode が必要です。`XEnhanced.xcodeproj` を開き、`XEnhanced` スキームの Release 構成を使用してください。

```sh
xcodebuild -project XEnhanced.xcodeproj \
  -scheme XEnhanced -configuration Release -sdk iphoneos \
  -derivedDataPath build CODE_SIGNING_ALLOWED=NO CODE_SIGNING_REQUIRED=NO
```

成果物: `build/Build/Products/Release-iphoneos/XEnhanced.dylib`

CMake による C++ 部分のみのビルドも可能です。Linux での CMake ビルドは iOS 向け dylib の生成や Objective-C / UIKit の検証を代替するものではありません。

`WebXTID.js` は既存の WebLogin 関連機能に必要となるリソースです。配布時はソースと一緒に保持してください。

## リリース

このリポジトリにはソースコードを置き、ビルド済み dylib,ipa は GitHub Releases の Assets で配布します。X 本体の IPA、署名証明書、個人の認証情報は含めません。

v1.0.0 は従来の開発版から公開用のバージョン番号を再設定したものです。iOS 向けの再ビルドと実機確認後に、そのビルド成果物をリリースしてください。

## ライセンス・クレジット

GPL-3.0。詳細は [LICENSE](LICENSE) および [NOTICE.md](NOTICE.md) を参照してください。

このプロジェクトは [NeoFreeBird](https://github.com/NeoFreeBird/app) の一部ソースと実装を使用・参考にしています。X Corp. および NeoFreeBird の公式プロジェクトではありません。
