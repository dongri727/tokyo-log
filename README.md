# TokyoLog

TokyoLogは、東京に関する歴史的な出来事を「いつ・どこで・何が起きたか」という視点で閲覧・登録するFlutterアプリです。ChronoMap Projectのデータベースから、TokyoLogタグが付けられた情報を取得して表示します。

## 主な機能

- 東京に関する出来事の一覧表示
- 年月日、名称、場所によるクラシック年表表示
- 地理座標と時間軸を組み合わせた3D表示
- 伸縮可能な時間軸による時代別表示
- 新しい出来事の登録
- 各機能の操作方法を説明するヒント画面

## 技術構成

- Flutter / Dart
- Serverpod
- Provider
- flutter_echarts
- WebView

## Serverpod接続

通常は次の本番APIへ接続します。

```text
https://chronomap.api.serverpod.space/
```

接続先は、起動時の`SERVERPOD_URL`で変更できます。

```sh
flutter run --dart-define=SERVERPOD_URL=http://localhost:8080/
```

## 開発環境

### 必要なもの

- Flutter SDK
- Dart SDK
- 対象プラットフォームの開発環境
- ChronoMap Serverpodプロジェクトで生成された`acorn_client`

このプロジェクトは、現在次の相対パスにある生成済みServerpodクライアントを参照します。

```text
../../serverpod/acorn/acorn_client
```

上記のクライアントを配置したあと、依存パッケージを取得して起動します。

```sh
flutter pub get
flutter run
```

## プロジェクト構成

```text
lib/
├── add_events/  # 出来事の登録
├── fetch/       # Serverpodからのデータ取得
├── hints/       # ヘルプ・説明画面
├── scalable/    # 伸縮可能な時間軸
├── search/      # 検索結果・年表・3D表示
└── utils/       # 共通UIとテーマ
```

## ChronoMap Project

ChronoMap Projectは、歴史的な出来事を時間と場所の両面から記録・探索することを目的としたプロジェクトです。

- [ChronoMap Web](https://chronomap.serverpod.space)
- [Chrono-Spatial Museum](https://chrono-spatial-museum.web.app)

## 公開について

このリポジトリにはFlutterクライアントを収録しています。Serverpodの本番環境、データベース、認証情報は含まれていません。
