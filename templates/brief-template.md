# 発注文テンプレート / Brief Template

このテンプレートは **deliverable-evidence-gate** スキルの規則（成果物ファイル先行作成・骨格・進捗記録・完了マーカー）を組み込んだ発注文の雛形です。日本語・英語併記で使用してください。

---

## 共通ヘッダー / Common Header

```markdown
# 発注：<作業名> / Order: <Task Name>

**適用スキル / Applied Skills**: deliverable-evidence-gate
**優先度 / Priority**: High / Medium / Low
**期限 / Deadline**: YYYY-MM-DD HH:MM (JST/UTC)
```

---

## 1. 背景・目的 / Background & Purpose

### 日本語
（ここで作業の背景、目的、期待される成果を簡潔に記述）

### English
(Describe the background, purpose, and expected outcome concisely)

---

## 2. 作業範囲 / Scope

### 日本語
- 対象：
- 除外：
- 成果物ファイル（必須）：`report.md` 等、具体的なファイル名・パスを列挙

### English
- Target:
- Out of scope:
- Deliverable file(s) (required): List specific filenames/paths such as `report.md`

---

## 3. 手順・ステップ / Procedure & Steps

> **deliverable-evidence-gate 規則**：成果物ファイルは **最初に作成し、骨格（見出し構成）だけ先に書く**。各ステップ完了ごとに追記する。最後にまとめて書かない。

### 日本語

| Step | 内容 | 成果物への追記内容 | 完了判定 |
|------|------|-------------------|----------|
| 1    |      |                   |          |
| 2    |      |                   |          |
| 3    |      |                   |          |

### English

| Step | Action | Append to Deliverable | Done Criteria |
|------|--------|----------------------|---------------|
| 1    |        |                      |               |
| 2    |        |                      |               |
| 3    |        |                      |               |

---

## 4. 進捗記録 / Progress Log

> **deliverable-evidence-gate 規則**：開始時の実モデル名、ステップ完了、保存したファイル名を **都度記録** する。

### 日本語

```markdown
## 進捗記録 / Progress Log

- **開始 / Start**: YYYY-MM-DD HH:MM — Model: <実モデル名 / Actual model name>
- **Step 1 完了 / Step 1 done**: YYYY-MM-DD HH:MM — Saved: <ファイル名 / filename>
- **Step 2 完了 / Step 2 done**: YYYY-MM-DD HH:MM — Saved: <ファイル名 / filename>
- ...
```

### English

```markdown
## Progress Log

- **Start**: YYYY-MM-DD HH:MM — Model: <actual model name>
- **Step 1 done**: YYYY-MM-DD HH:MM — Saved: <filename>
- **Step 2 done**: YYYY-MM-DD HH:MM — Saved: <filename>
- ...
```

---

## 5. 中間データ保存ルール / Intermediate Data Rule

> **deliverable-evidence-gate 規則**：計算結果の CSV 等は、生成した時点で保存する。セッションが消えてもデータが残ればレポートだけ書き直せる。

### 日本語
- 保存先ディレクトリ：
- ファイル命名規則：

### English
- Save directory:
- File naming convention:

---

## 6. 完了条件・マーカー / Completion Criteria & Marker

> **deliverable-evidence-gate 規則**：レポートの末尾に **完了マーカー** を書き、それをもって完了とする。マーカーがなければ未完了として扱う。

### 日本語
- 完了マーカー：`<!-- COMPLETE -->` （または `## 完了`）
- 成果物ファイルが存在し、骨格より大きくなり、完了マーカーがあることの **3点** が揃って初めて「完了」と報告する
- `usage.completed=true` やセッションの正常終了は証拠にならない

### English
- Completion marker: `<!-- COMPLETE -->` (or `## 完了`)
- All three must be present before reporting "done": (1) deliverable file exists, (2) file has grown beyond the skeleton, (3) completion marker is present
- `usage.completed=true` or normal session exit are **not** evidence

---

## 7. 検証・アップロード確認 / Verification & Upload Check

> **deliverable-evidence-gate 規則**：アップロード後はサイズまたは MD5 を読み戻して一致を確認する。

### 日本語
- アップロード先：
- 検証方法：`wc -c` / `md5sum` 等で読み戻し確認

### English
- Upload destination:
- Verification method: Read back with `wc -c` / `md5sum` etc. and confirm match

---

## 8. 停止確認 / Stop Verification

> **deliverable-evidence-gate 規則**：停止の確認は 2 点セット。(a) そのセッション ID の新しいログ行が止まっていること、(b) セッション一覧に残っていないこと。`/stop` が `"No session found"` を返したら、その事実をそのまま報告する。コマンドを発行しただけで「停止済み」と言わない。

### 日本語
- 確認手順：

### English
- Verification steps:

---

## 9. 失敗時の報告フォーマット / Failure Report Format

> **deliverable-evidence-gate 規則**：謝罪で終わらせない。対策案・代替案・情報源・出典・スケジュールの 4〜5 点セットで報告する。

### 日本語
```
## 失敗報告 / Failure Report

- 発生したこと / What happened:
- 対策案 / Countermeasure:
- 代替案 / Alternative:
- 情報源 / Information source:
- 出典 / Citation:
- 次回スケジュール / Next schedule:
```

### English
```
## Failure Report

- What happened:
- Countermeasure:
- Alternative:
- Information source:
- Citation:
- Next schedule:
```

---

## 10. 新規失敗パターンの記録 / New Failure Pattern Recording

> **deliverable-evidence-gate 規則**：新しい失敗パターンが見つかったら、このスキルに実例として追記する（コントリビュート歓迎）。

### 日本語
- パターン名：
- 再現手順：
- 対策：

### English
- Pattern name:
- Reproduction steps:
- Countermeasure:

---

## 使用上の注意 / Notes

- 個人名・内部パス・案件名は入れない
- 数値を創作しない（未確認は「未確認」と明記）
- このテンプレートをコピーして発注文（brief.md）を作成し、同フォルダに置いてから作業を開始する
- 発注文自体にも「成果物ファイル先行作成」を適用し、brief.md 作成直後に骨格を書くこと

---

## License

MIT License — see [LICENSE](../LICENSE) for full license text.