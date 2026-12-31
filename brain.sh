#!/bin/bash
# ゴリラ頭脳（Obsidian避難コピー）更新スクリプト
# 使い方: bash ~/brain.sh "zipのリンク" "2027-01-08 避難コピー更新"
# pull → zip取得・検査 → 保管庫へ丸ごと反映（消えたファイルも消す）
#      → status表示で止まる → yなら add/commit/push、Enterなら元に戻す
# .git と .obsidian（Obsidianの設定）は触らない。

if [ $# -lt 2 ]; then
  echo "使い方: bash ~/brain.sh \"zipのリンク\" \"更新の説明\""
  exit 1
fi

LINK="$1"
MSG="$2"

# --- 保管庫の場所を探す ---
VAULT=""
if [ -n "${BRAIN_VAULT:-}" ]; then
  VAULT="$BRAIN_VAULT"
else
  for CAND in \
    "$HOME/storage/shared/Obsidian/ゴリラ頭脳" \
    "/storage/emulated/0/Obsidian/ゴリラ頭脳" \
    "$HOME/Obsidian/ゴリラ頭脳"
  do
    if [ -f "$CAND/00_入口.md" ]; then
      VAULT="$CAND"
      break
    fi
  done
fi

if [ -z "$VAULT" ] || [ ! -f "$VAULT/00_入口.md" ]; then
  echo "保管庫「ゴリラ頭脳」が見つかりません。ここで終了します"
  echo "探した場所: ~/storage/shared/Obsidian/ゴリラ頭脳 など"
  echo "Termuxで共有ストレージが見えない時は、先に termux-setup-storage を実行してください"
  exit 1
fi

cd "$VAULT" || { echo "保管庫へ移動できませんでした"; exit 1; }
echo "保管庫: $VAULT"

if [ ! -d .git ]; then
  echo "この保管庫はまだGitリポジトリになっていません。初回設定を先にやってください"
  exit 1
fi

# --- 未コミットの変更があったら止まる（上書き事故防止） ---
DIRTY="$(git status --porcelain)"
if [ -n "$DIRTY" ]; then
  echo "未コミットの変更が残っています。先にそちらを片付けてください。ここで終了します"
  git status --short
  exit 1
fi

echo "== 1. pull =="
git pull --ff-only || { echo "pullで止まりました。ここで終了します"; exit 1; }

# --- zipを取得して一時フォルダで検査する（保管庫にはまだ触らない） ---
TMP="$(mktemp -d)" || { echo "一時フォルダを作れませんでした"; exit 1; }
trap 'rm -rf "$TMP"' EXIT
mkdir -p "$TMP/stage"

echo "== 2. zipを取って検査 =="
if [ -f "$LINK" ]; then
  cp "$LINK" "$TMP/pack.zip" || { echo "zipをコピーできませんでした"; exit 1; }
else
  wget -O "$TMP/pack.zip" "$LINK" || { echo "zipの取得で止まりました。リンクの期限切れかもしれません"; exit 1; }
fi

# 危ない中身（絶対パス・親フォルダ参照・.git・.obsidian）が入っていたら止まる
if unzip -Z1 "$TMP/pack.zip" | grep -Eq '(^/|(^|/)\.\.(/|$)|^\.git(/|$)|^\.obsidian(/|$))'; then
  echo "zipに想定外のファイルが入っています。ここで終了します"
  exit 1
fi

unzip -q -o "$TMP/pack.zip" -d "$TMP/stage" || { echo "展開で止まりました"; exit 1; }

# zipの中が「ゴリラ頭脳」フォルダ1つで包まれていたら、その中を見る
SRC="$TMP/stage"
if [ ! -f "$SRC/00_入口.md" ] && [ -f "$SRC/ゴリラ頭脳/00_入口.md" ]; then
  SRC="$SRC/ゴリラ頭脳"
fi

for REQ in "00_入口.md" "01_メモリ.md" "02_開発引き継ぎ.md"; do
  if [ ! -s "$SRC/$REQ" ]; then
    echo "zipに $REQ が無いか空です。壊れたパックの可能性があるので終了します"
    exit 1
  fi
done
for DIR in "10_スペース" "20_運用ルール" "30_自作スキル" "40_開発の実物"; do
  if [ -z "$(find "$SRC/$DIR" -type f 2>/dev/null | head -1)" ]; then
    echo "zipの $DIR が空です。壊れたパックの可能性があるので終了します"
    exit 1
  fi
done
NEWCOUNT="$(cd "$SRC" && find . -type f | wc -l)"
echo "新しいパック: ${NEWCOUNT}ファイル"

# --- 保管庫へ反映する（新しいパックに無いファイルは消す） ---
(cd "$SRC" && find . -type f | sed 's|^\./||' | sort) > "$TMP/newlist"
find . -type f \
  -not -path './.git/*' -not -path './.obsidian/*' -not -path './.trash/*' \
  | sed 's|^\./||' | sort > "$TMP/oldlist"
comm -23 "$TMP/oldlist" "$TMP/newlist" | grep -vx ".gitignore" > "$TMP/deletions"

echo "== 3. 保管庫へ反映 =="
(cd "$SRC" && tar cf - .) | tar xf - || { echo "反映で止まりました。git statusを確認してください"; exit 1; }
while IFS= read -r F; do
  [ -n "$F" ] && rm -f -- "$F"
done < "$TMP/deletions"
find . -mindepth 1 -type d -empty \
  -not -path './.git*' -not -path './.obsidian*' -not -path './.trash*' \
  -delete 2>/dev/null

# Obsidianの設定フォルダはGitに入れない
touch .gitignore
for LINE in ".obsidian/" ".trash/"; do
  grep -qxF "$LINE" .gitignore || echo "$LINE" >> .gitignore
done

# --- 変更が無ければ終わり ---
if [ -z "$(git status --porcelain)" ]; then
  echo "変更はありませんでした。保管庫はすでに最新です"
  exit 0
fi

echo "== 4. 変更内容の確認 =="
git -c core.quotepath=false status --short
echo ""
echo "コミット説明: $MSG"
read -p "この内容でpushしますか？ [y/N] " ANS
if [ "$ANS" != "y" ] && [ "$ANS" != "Y" ]; then
  echo "中止しました。保管庫を更新前の状態に戻します"
  git restore --staged --worktree . 2>/dev/null
  # 新しく増えた未追跡ファイルだけ消す（元からあった物は触らない）
  comm -13 "$TMP/oldlist" "$TMP/newlist" | while IFS= read -r F; do
    [ -n "$F" ] && rm -f -- "$F"
  done
  if ! grep -qx ".gitignore" "$TMP/oldlist"; then
    rm -f .gitignore
  fi
  find . -mindepth 1 -type d -empty \
    -not -path './.git*' -not -path './.obsidian*' -not -path './.trash*' \
    -delete 2>/dev/null
  echo "元に戻しました"
  exit 0
fi

echo "== 5. add / commit / push =="
git add -A || { echo "addで止まりました"; exit 1; }
git commit -m "$MSG" || { echo "commitで止まりました"; exit 1; }
git push || { echo "pushで止まりました。commitは済んでいます。後で git push だけ実行してください"; exit 1; }

echo ""
echo "完了しました。ゆちに「完了」と伝えてください"
