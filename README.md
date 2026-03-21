# Claude Code マーケットプレイス

## Structure

Claude Code マーケットプレイスを通じて、プラグインを配布しています。

マーケットプレイスファイル:

- `./.claude-plugin/marketplace.json`

プラグインマニフェスト:

- `./plugins/aidlc-light/.claude-plugin/plugin.json`

参考:

- [プラグインマーケットプレイスの作成と配布](https://code.claude.com/docs/ja/plugin-marketplaces)

## How to use

```sh
/plugin marketplace add koyama0318/koyama0318-marketplace
/plugin install aidlc-light@koyama0318-plugins
```

---

## Plugin: aidlc-light

### AI-DLC概念

スコープ:

| 要素       | 説明                                                              |
| ---------- | ----------------------------------------------------------------- |
| **Intent** | ビジネス目標を表す高レベルの目的声明                              |
| **Unit**   | 意図を分解した自己完結型の作業ブロック（DDDのサブドメインに類似） |
| **Bolt**   | スプリントに代わる最小反復サイクル（時間〜日単位）                |

フェーズ:

| 要素             | 説明                                                     |
| ---------------- | -------------------------------------------------------- |
| **Inception**    | モブエラボレーションでユーザーストーリー・ユニットを定義 |
| **Construction** | ドメイン設計→論理設計→コード生成→テストの流れ            |
| **Operation**    | AIによる監視・異常検知・推奨アクション                   |

### Commands

core-commands:

| command                      | description                            | uses                                                        |
| ---------------------------- | -------------------------------------- | ----------------------------------------------------------- |
| `/aidlc-light:init-workflow` | ワークフローの生成                     | `/aidlc-light:refine-intent`, `/aidlc-light:decompose`      |
| `/aidlc-light:plan`          | Intentの実行計画                       | `/aidlc-light:refine-intent`, `/aidlc-light:decompose`      |
| `/aidlc-light:design`        | ドメインモデリングとアーキテクチャ設計 | `/aidlc-light:domain-design`, `/aidlc-light:logical-design` |
| `/aidlc-light:coding`        | BoltのTDD実装と品質レビュー            | `/aidlc-light:proto`, `/aidlc-light:review`                 |
| `/aidlc-light:deploy`        | デプロイ                               |                                                             |

sub-commands:

| command                       | description                    |
| ----------------------------- | ------------------------------ |
| `/aidlc-light:refine-intent`  | Intentドラフトを精査・改善提案 |
| `/aidlc-light:decompose`      | IntentをUnitごとに分割         |
| `/aidlc-light:domain-design`  | ドメインモデリング             |
| `/aidlc-light:logical-design` | アーキテクチャ設計             |
| `/aidlc-light:proto`          | プロトタイプ作成               |
| `/aidlc-light:review`         | レビュー                       |
| `/aidlc-light:lint-docs`      | ドキュメントのリント           |

util-commands:

| command               | description                  |
| --------------------- | ---------------------------- |
| `/aidlc-light:status` | ワークフローのステータス表示 |
| `/aidlc-light:help`   | コマンド一覧表示             |

### 依存プラグイン

- ralph-loop

### Artefacts

```txt

```
