# Mac の Claude に貼り付ける依頼文

Mac で Claude Code（デスクトップアプリのローカルセッション）を新しく開き、
下の枠の中をそのまま貼り付けてください。Mac にしかない設定や仕組みを、このリポジトリにまとめてもらいます。

```
PC（ローカル）で動いている Claude の設定と自動処理を、クラウドに移すための棚卸しをしてください。
送り先は GitHub の非公開リポジトリ monmejames/claude-home です。clone して作業し、最後に main に push してください。

1. 次を調べて、migration/INVENTORY.md に一覧を書く（場所・何をするものか・どのくらいの頻度で動くか）
   - ~/.claude/CLAUDE.md と、各プロジェクトフォルダの CLAUDE.md
   - ~/.claude/skills/ の自作スキル
   - ~/.claude/settings.json の hooks、~/.claude/scripts/ の中身（notify-delete.py など）
   - 定期実行の仕組み：crontab -l、~/Library/LaunchAgents/ の自作 plist、Claude アプリの定期タスク
   - LINE公式アカウント「AIニュース情報」の毎日配信の仕組み（スクリプト・実行タイミング・使っているAPI）
   - muse-vm で1時間ごとに立ち上がっているセッションの正体（何がそれを起動しているか）
2. コピーするもの
   - CLAUDE.md の中身 → リポジトリ直下の CLAUDE.md の末尾に「## PCから移した指示」として追記
   - 自作スキル → skills/ にフォルダごと
   - 自動処理のスクリプト → scripts/ の下に、用途ごとのフォルダで
3. 秘密情報の扱い（厳守）
   - APIキー・トークン・パスワード・.env の値は絶対にコピーしない、出力しない
   - スクリプト内に直書きされていたら、環境変数から読む形に書き換える
   - 必要な秘密情報は「名前・使い先のホスト名・どのヘッダーで送るか」だけを migration/SECRETS_NEEDED.md に書く
4. Mac 専用で、クラウドでは動かないもの（Mac のアプリ操作、ローカルファイルの監視など）は、
   INVENTORY.md に「クラウド不可」として理由と一緒に書く
5. 何も止めない・消さない。PC側の仕組みはクラウド版が動くまで今のまま残す
6. commit して push。最後に、見つけたものの一覧を日本語で短く報告する
```
