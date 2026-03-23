# Inception フェーズ設計: plan / refine-intent / decompose

## Context

aidlc-light の init-workflow で `.aidlc-light/` ディレクトリと concepts.md / context-map.md の自動生成はできている。次のステップとして、ユーザーの粗いアイデアを構造化された Intent に精査し、それを DDD バウンデッドコンテキストに基づいて Unit に分解する inception フェーズを実装する。

---

## 設計方針

- Intent は**複数対応** (`intent-001.md`, `intent-002.md`, ...)
- refine-intent は **4セクション(ゴール/背景/成功基準/制約) + ユーザーストーリー + リスク分析** を生成
- decompose は **context-map.md の既存 BC のみ** を Unit 化（新 BC が必要なら先に context-map を更新してもらう）
- 状態管理は frontmatter の `status: draft | confirmed`
- テンプレートは既存の `@perspective` / `@format` / `@check` パターンを踏襲

---

## 1. init-workflow への変更

### config.json に追加するディレクトリ/テンプレート

```json
{
  "root": ".aidlc-light",
  "directories": [
    "prd",
    "prd/user-stories",
    "prd/risks",
    "prd/intents",
    "design",
    "decisions",
    "backlog"
  ],
  "files": [
    { "path": "prd", "template": "concepts.md" },
    { "path": "design", "template": "context-map.md" }
  ]
}
```

- `prd/intents/` : Intent ファイル置き場
- `prd/risks/` : リスク分析ファイル置き場
- `prd/user-stories/` : 既存（変更なし）

---

## 2. 新規ファイル一覧

```
plugins/aidlc-light/skills/
├── plan/
│   ├── SKILL.md
│   ├── assets/
│   │   ├── intent.md          # Intent テンプレート
│   │   ├── user-story.md      # ユーザーストーリーテンプレート
│   │   ├── risk.md            # リスク分析テンプレート
│   │   └── unit.md            # Unit テンプレート
│   └── evals/
│       └── evals.json
├── refine-intent/
│   ├── SKILL.md
│   └── evals/
│       └── evals.json
└── decompose/
    ├── SKILL.md
    └── evals/
        └── evals.json
```

---

## 3. テンプレート設計

### 3.1 intent.md テンプレート

出力先: `.aidlc-light/prd/intents/intent-{NNN}.md`

```markdown
---
status: draft
created: { { date } }
confirmed: null
---

# Intent: {{title}}

<!--
@doc-meta
type: prd/intent
validation:
  format: 各セクションは指定された構造に従うこと
  accuracy: concepts.md のスコープ・成功指標と整合すること
  perspective: ビジネスゴールの視点で「何を達成するか」を説明すること
-->

## ゴール・ビジョン

<!--
@perspective: 達成すべきビジネスゴールを1-2段落で記述する
@format:
  - 1段落目: 達成したい状態（ゴール）を一文で
  - 2段落目: そのゴールが実現するビジョン・世界観
@check: concepts.md の概要・解決策と方向性が一致しているか
-->

## 背景・動機

<!--
@perspective: なぜ今このゴールに取り組むのかの文脈を説明する
@format:
  - 箇条書きまたは1-3段落
  - 現状の課題・機会を具体的に記述
  - 「なぜ今か」のタイミングの根拠を含む
@check: concepts.md の課題セクションと整合しているか
-->

## 成功基準

<!--
@perspective: Intentが「達成された」と判断するための測定可能な基準
@format:
  - 箇条書き（2-5項目）
  - 各基準は測定可能であること（数値・状態・期限のいずれかを含む）
  - concepts.md の成功指標を具体化・絞り込んだもの
@check: concepts.md の成功指標のサブセットまたは具体化になっているか
-->

## 制約

<!--
@perspective: ゴール達成にあたっての制約条件を明示する
@format:
  - 箇条書き（1-5項目）
  - 技術的制約、ビジネス的制約、時間的制約を区分する
  - 各制約が「なぜ制約なのか」の理由を簡潔に付記
@check: concepts.md のスコープ外と矛盾していないか
-->
```

### 3.2 user-story.md テンプレート

出力先: `.aidlc-light/prd/user-stories/intent-{NNN}-stories.md`

```markdown
---
intent: intent-{NNN}
---

# ユーザーストーリー: {{intent title}}

<!--
@doc-meta
type: prd/user-story
validation:
  format: ストーリー形式に従うこと
  accuracy: Intent の成功基準と対応すること
  perspective: ユーザー視点で記述すること
-->

## ストーリー一覧

<!--
@perspective: ユーザー視点で「誰が/何を/なぜ」を明確にする
@format:
  - 各ストーリーは「〜として、〜したい、なぜなら〜」形式
  - Intent の成功基準ごとに1つ以上のストーリー
  - 受け入れ条件を各ストーリーに付記
@check: Intent の成功基準を網羅しているか
-->
```

### 3.3 risk.md テンプレート

出力先: `.aidlc-light/prd/risks/intent-{NNN}-risks.md`

```markdown
---
intent: intent-{NNN}
---

# リスク分析: {{intent title}}

<!--
@doc-meta
type: prd/risk
validation:
  format: リスク分析の構造に従うこと
  accuracy: Intent の制約と整合すること
  perspective: リスク管理の視点で記述すること
-->

## リスク一覧

<!--
@perspective: Intent 達成を阻害しうるリスクを特定する
@format:
  - 各リスク: 内容 / 影響度(高/中/低) / 発生確率(高/中/低) / 対策
  - 技術リスク、ビジネスリスク、スケジュールリスクを区分
  - 3-10項目
@check: Intent の制約セクションと整合しているか
-->

## 前提条件

<!--
@perspective: Intent が成立するために必要な前提を列挙する
@format:
  - 箇条書き
  - 各前提に「崩れた場合の影響」を付記
@check: リスク一覧と矛盾していないか
-->
```

### 3.4 unit.md テンプレート

出力先: `.aidlc-light/backlog/{unit-slug}/unit.md`

```markdown
---
unit: { { unit-name } }
intent: intent-{NNN}
bounded_context: { { bc-name } }
status: planned
---

# Unit: {{unit-name}}

<!--
@doc-meta
type: backlog/unit
validation:
  format: Unit 定義の構造に従うこと
  accuracy: context-map.md のバウンデッドコンテキスト定義と一致すること
  perspective: 実行可能な作業単位としてスコープと完了条件を明確にする
-->

## スコープ

<!--
@perspective: この BC の責務内で Intent 達成に必要な作業範囲を記述する
@format:
  - 箇条書き
  - 検証可能な粒度で書く
  - Intent の成功基準のどの部分に貢献するかを明示
@check: 対応する BC の責務を超えていないか
-->

## 受け入れ基準

<!--
@perspective: この Unit が「完了した」と判断するための具体的な条件
@format:
  - 箇条書き（2-5項目）
  - 各基準は「〜ができる」「〜が動作する」の形式
  - テスト可能な記述であること
@check: スコープの項目と対応しているか
-->

## 関連バウンデッドコンテキスト

<!--
@perspective: context-map.md から対応する BC の情報を転記・参照する
@format:
  - BC名
  - 責務（context-map.md から）
  - 主要な概念/エンティティ
  - 他BCとの関係（上流/下流等）
@check: context-map.md の定義と完全に一致しているか
-->
```

---

## 4. スキル設計

### 4.1 `/aidlc-light:plan` (main command)

**役割**: Inception フェーズのオーケストレーター

**フロー**:

```
plan 開始
    │
    ├─ prd/intents/ が空 or 新規 Intent 作成
    │   └─ ユーザーに粗いアイデア（〜3行）を入力してもらう
    │       └─ /aidlc-light:refine-intent を呼び出し
    │           └─ intent-{NNN}.md (draft) + stories + risks を生成
    │               └─ レビューフローへ
    │
    ├─ 指定 Intent が draft
    │   └─ レビューフロー
    │       ├─ 修正あり → /aidlc-light:refine-intent（修正指示付き）
    │       └─ 承認 → status: confirmed に更新
    │           └─ /aidlc-light:decompose を呼び出し
    │
    └─ 指定 Intent が confirmed で Unit 未生成
        └─ /aidlc-light:decompose を呼び出し
```

**手順**:

1. 状態判定: `prd/intents/` を走査し、既存 Intent の一覧と状態を表示
2. 新規 or 既存を選択（複数 Intent 対応）
3. 新規: ユーザー入力 → refine-intent → レビューループ
4. Draft: 内容提示 → 修正 or 確定
5. Confirmed: decompose 呼び出し
6. 完了報告: Intent 要約 + Unit 一覧 + 次のステップ案内

### 4.2 `/aidlc-light:refine-intent` (sub command)

**役割**: 粗いアイデアを構造化された Intent + ユーザーストーリー + リスクに展開

**手順**:

1. コンテキスト読み込み: concepts.md + ユーザー入力（粗いテキスト or 修正フィードバック）
2. Intent 番号の決定: 既存の最大番号 + 1（新規の場合）
3. Intent 構造化: テンプレートの @perspective/@format に従い4セクション生成
4. ユーザーストーリー生成: Intent の成功基準からストーリーを導出
5. リスク分析生成: Intent の制約 + concepts.md から推定
6. 整合性チェック: concepts.md との整合、ストーリーが成功基準を網羅しているか
7. ファイル出力:
   - `prd/intents/intent-{NNN}.md` (status: draft)
   - `prd/user-stories/intent-{NNN}-stories.md`
   - `prd/risks/intent-{NNN}-risks.md`
8. 結果報告

### 4.3 `/aidlc-light:decompose` (sub command)

**役割**: Confirmed Intent を BC 境界に基づいて Unit に分割

**手順**:

1. 入力読み込み: 指定の intent-{NNN}.md (confirmed) + context-map.md
2. Unit 境界の特定: Intent の成功基準を達成するために必要な BC を特定
3. **既存 BC のみ**: context-map.md にない BC は Unit 化しない。カバーできない領域がある場合は警告し、context-map.md の更新を促す
4. Unit 定義生成: 各 BC について unit.md テンプレートに従い生成
5. Unit 間の依存関係確認: context-map.md の上流/下流関係から実行順序を推奨
6. ファイル出力: `backlog/{unit-slug}/unit.md`
7. バリデーション:
   - 全 Unit のスコープが Intent 成功基準を網羅しているか
   - 各 Unit が対応 BC の責務内か
   - Unit 間のスコープ重複がないか
8. ユーザー確認 → 完了報告

---

## 5. 状態管理まとめ

| ファイル        | status      | 遷移                        |
| --------------- | ----------- | --------------------------- |
| intent-{NNN}.md | `draft`     | refine-intent が作成        |
| intent-{NNN}.md | `confirmed` | plan がユーザー承認後に更新 |
| unit.md         | `planned`   | decompose が作成            |

---

## 6. 実装順序

1. **config.json 更新**: `prd/intents/`, `prd/risks/` ディレクトリ追加
2. **テンプレート作成**: `plan/assets/` に intent.md, user-story.md, risk.md, unit.md
3. **refine-intent/SKILL.md** 作成（独立、他スキルに依存しない）
4. **decompose/SKILL.md** 作成（独立、他スキルに依存しない）
5. **plan/SKILL.md** 作成（refine-intent と decompose を参照）
6. **evals** 作成（各スキル3ケース以上）

---

## 7. 検証方法

1. `init-workflow` 実行 → `prd/intents/`, `prd/risks/` ディレクトリが作成されることを確認
2. `/aidlc-light:plan` 実行 → 粗いアイデア入力 → intent-001.md (draft) + stories + risks が生成されることを確認
3. draft レビュー → 修正ループが動作することを確認
4. confirmed 後 → decompose が呼ばれ、backlog/ に Unit が生成されることを確認
5. context-map.md にない BC が必要な場合に警告が出ることを確認

---

## 8. 変更対象ファイル一覧

### 既存ファイルの変更

- `plugins/aidlc-light/skills/init-workflow/assets/config.json` : ディレクトリ追加

### 新規作成

- `plugins/aidlc-light/skills/plan/SKILL.md`
- `plugins/aidlc-light/skills/plan/assets/intent.md`
- `plugins/aidlc-light/skills/plan/assets/user-story.md`
- `plugins/aidlc-light/skills/plan/assets/risk.md`
- `plugins/aidlc-light/skills/plan/assets/unit.md`
- `plugins/aidlc-light/skills/plan/evals/evals.json`
- `plugins/aidlc-light/skills/refine-intent/SKILL.md`
- `plugins/aidlc-light/skills/refine-intent/evals/evals.json`
- `plugins/aidlc-light/skills/decompose/SKILL.md`
- `plugins/aidlc-light/skills/decompose/evals/evals.json`
