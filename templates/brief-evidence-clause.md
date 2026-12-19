# Evidence clause for work briefs

Paste this into every brief you dispatch to a subordinate agent. Replace
`<report-path>` with the deliverable path. Japanese version below.

---

## Completion evidence (mandatory)

- Create the deliverable file `<report-path>` immediately on starting, with
  its heading structure (skeleton) only. Append each step's result to the
  file as it completes; never write everything at the end.
- Save intermediate data (CSVs, calculation results, downloads) to disk the
  moment it is produced, and record the saved filenames in the report.
- Update the progress record at every step: actual model name at start, step
  completions, saved filenames.
- End the report with the completion marker `<!-- COMPLETE -->`. Without the
  marker, the work is treated as incomplete, whatever you report in chat.
- Include a self-audit section and mark anything unverified as unverified
  (write "none" explicitly if there is nothing unverified).
- If you claim something was saved, uploaded, or matched, attach the evidence
  in the same file: the command you ran and its output, a diff, or a
  read-back size/hash. Claims without evidence are treated as not done.

---

## 完了証拠（必須）

- 成果物ファイル `<report-path>` は作業開始直後に作成し、見出し構成（骨格）だけ先に書くこと。各ステップの結果はその都度ファイルへ追記し、最後にまとめて書かないこと。
- 中間データ（CSV、計算結果、ダウンロード物）は生成した時点でディスクへ保存し、保存したファイル名を報告書に記録すること。
- 進捗記録はステップごとに更新すること。開始時の実モデル名、ステップの完了、保存したファイル名。
- 報告書の末尾に完了マーカー `<!-- COMPLETE -->` を書くこと。マーカーがなければ、チャットで何と報告しても未完了として扱う。
- 自己監査欄を含め、未確認事項は未確認と明記すること（無ければ「未確認なし」と明記）。
- 「保存済み」「アップロード済み」「一致した」と主張する場合は、同じファイル内に証拠（確認コマンドと出力、diff、読み戻したサイズ／ハッシュ）を添付すること。証拠のない主張は未実施として扱う。
