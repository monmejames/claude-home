# claude-home

クラウドで動く Claude セッションの置き場所です。PCを閉じていても、スマホからでも同じ設定で動かすために使います。

## 使い方
- 初回だけ `git config core.hooksPath .githooks` を実行すると、鍵情報の自動チェックが有効になる。
- 新しいセッションは、このリポジトリを選んでクラウド環境（Default）で始める。
- 定期タスクは、このリポジトリの `scripts/` を実行する形にする。

## PC→クラウド移行チェックリスト
- [x] リポジトリを作り、GitHub に上げる
- [x] 鍵情報を上げないための除外設定（.gitignore）と、保存時の自動チェック（.githooks/pre-commit）を入れる
- [x] 共通指示（CLAUDE.md）の土台を作る
- [x] 請求書送付依頼スクリプトを、トークン直書きなしの形で `scripts/chatwork/` に置く
- [ ] Mac の Claude に `migration/MAC_EXPORT_PROMPT.md` を貼って、設定・スキル・自動処理を棚卸し
- [ ] Chatwork などのトークンを、環境のシークレットに入れる（値はファイルに書かない）
- [ ] LINE「AIニュース情報」毎日配信を、クラウドの定期タスクに移す
- [ ] 既存のクラウド定期タスクを、このリポジトリのスクリプトを使う形に書き換える
- [ ] クラウド版の動作を確認してから、PC側の自動処理を止める
- [ ] PCの Claude アプリ「設定 → Claude Code → Remote Control」でつなぎ込みを外す
- [ ] 本社_butart などの資料を Google Drive に移す
