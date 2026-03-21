---
name: init-workflow
description: .aidlc-light/ ディレクトリとテンプレートを作成し、ドキュメントを自動生成する。新規プロジェクトのセットアップや既存プロジェクトへの導入時に使う。
---

# init-workflow

ワークフローの初期セットアップ。ディレクトリ作成とドキュメント生成をまとめて行う。

## 構成

ディレクトリとファイルの定義は `assets/config.json` で一元管理。テンプレートは `assets/` に配置。構成を変更したい場合は config.json とテンプレートを編集する。

## フロー

```
init-workflow 開始
    │
    ├─ .aidlc-light/ が存在しない
    │   └─ scaffold.sh --diff を実行
    │       └─ ドキュメントを生成するか確認
    │           ├─ はい → /aidlc-light:generate-docs
    │           └─ いいえ → 完了
    │
    └─ .aidlc-light/ が存在する
        └─ ユーザーに確認
            ├─ リセット → scaffold.sh --reset → ドキュメント生成の確認へ
            ├─ 差分追加 → scaffold.sh --diff → ドキュメント生成の確認へ
            └─ キャンセル → 終了
```

## 手順

### 1. 存在チェックとモード決定

プロジェクトルートに `.aidlc-light/` が存在するか確認する。

- **存在しない場合**: `--diff` モードでステップ2へ
- **存在する場合**: ユーザーに確認
  - **リセット** → `--reset` モードでステップ2へ
  - **差分追加** → `--diff` モードでステップ2へ
  - **キャンセル** → 終了

### 2. ディレクトリ作成

`scripts/scaffold.sh` を実行する:

```bash
bash <skill_dir>/scripts/scaffold.sh <project_root> <skill_dir> [--reset|--diff]
```

- `<project_root>`: ユーザーのプロジェクトルート（カレントディレクトリ）
- `<skill_dir>`: このスキルのディレクトリパス

### 3. ドキュメント生成の確認

ユーザーに「ドキュメントを自動生成しますか？」と確認する。

- **はい**: `/aidlc-light:generate-docs` スキルを呼び出す
- **いいえ**: テンプレートのまま完了

### 4. 完了報告

セットアップ結果のサマリーを表示する:
- 作成されたディレクトリ構成
- 生成されたドキュメントの有無
- 次のステップの案内（例: `/aidlc-light:plan` でワークフローを開始）
