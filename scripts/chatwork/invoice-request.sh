#!/bin/bash
# 毎月25日：請求書送付依頼を Chatwork に送る（but art 14件＋留学キャリア1件）
# トークンは環境変数 CHATWORK_TOKEN から読む（ファイルに書かない）。
# 使い方: bash scripts/chatwork/invoice-request.sh [ルームID ...]
#   引数なし … 全ルームに送信
#   引数あり … 指定ルームだけ再送（失敗分の再試行用）
set -u
: "${CHATWORK_TOKEN:?CHATWORK_TOKEN が未設定です}"

BUTART_ROOMS=(406145924 406696055 395079539 376830945 261598269 229567241 402496255 385621408 345985656 256198485 379791315 239490828 253472714 444360219)
RYUGAKU_ROOMS=(443501284)

BUTART_MSG="お世話になっております。
※本メッセージは毎月25日に自動配信されています。請求書のやり取りに関係のない方はご無視ください。

今月分の請求書につきまして、毎月28日までに必ず下記フォームよりご送付いただきますようお願い致します。

なお、広告運用など、月末以降でないと金額の締めができないものにつきましては、別途ご相談ください。

■請求書フォーム
https://forms.gle/xSVBuTaKWCGZqfBb6"

RYUGAKU_MSG="お世話になっております。株式会社留学キャリアです。
※本メッセージは毎月25日に自動配信されています。請求書のやり取りに関係のない方はご無視ください。

今月分の請求書につきまして、25日締めにてご作成のうえ、毎月28日までに必ず下記フォームよりご送付いただきますようお願い致します。

■請求書フォーム
https://docs.google.com/forms/d/e/1FAIpQLSenW_04s9tR5grcs3I5nl0PRjZf4CRbgm-oUgkxuBhpx_lQMg/viewform"

OK=0; NG=0; RESULTS=""
send() {
  local RID=$1 MSG=$2 RESP CODE BODY
  RESP=$(curl -s -w "\n%{http_code}" -X POST -H "X-ChatWorkToken: $CHATWORK_TOKEN" \
    --data-urlencode "body=$MSG" "https://api.chatwork.com/v2/rooms/$RID/messages")
  CODE=$(echo "$RESP" | tail -n1); BODY=$(echo "$RESP" | sed '$d')
  if [ "$CODE" = "200" ]; then OK=$((OK+1)); RESULTS="${RESULTS}OK  rid${RID}\n"
  else NG=$((NG+1)); RESULTS="${RESULTS}NG  rid${RID}  http=${CODE}  body=${BODY}\n"; fi
}

in_list() { local x=$1; shift; for y in "$@"; do [ "$x" = "$y" ] && return 0; done; return 1; }

if [ $# -gt 0 ]; then
  for R in "$@"; do
    if in_list "$R" "${BUTART_ROOMS[@]}"; then send "$R" "$BUTART_MSG"
    elif in_list "$R" "${RYUGAKU_ROOMS[@]}"; then send "$R" "$RYUGAKU_MSG"
    else echo "対象外のルームIDのため送信しません: $R"; fi
  done
else
  for R in "${BUTART_ROOMS[@]}"; do send "$R" "$BUTART_MSG"; done
  for R in "${RYUGAKU_ROOMS[@]}"; do send "$R" "$RYUGAKU_MSG"; done
fi

echo "===== Invoice Request Result ($(TZ=Asia/Tokyo date '+%Y-%m-%d %H:%M JST')) ====="
echo "Success: ${OK} / Failed: ${NG}"
echo -e "${RESULTS}"
