#!/bin/bash
# ゴリラフィットネス納品スクリプト
# 使い方: bash ~/deliver.sh "zipのリンク" "vXXX 変更の説明" ファイル1 ファイル2 ...
# pull → zip展開 → status表示で確認 → yなら add/commit/push

if [ $# -lt 3 ]; then
  echo "使い方: bash ~/deliver.sh \"zipのリンク\" \"vXXX 変更の説明\" ファイル1 ファイル2 ..."
  exit 1
fi

LINK="$1"
MSG="$2"
shift 2
FILES=("$@")

cd ~/iron-log || { echo "iron-log フォルダが見つかりません"; exit 1; }

echo "== 1. pull =="
git pull || { echo "pullで止まりました。ここで終了します"; exit 1; }

echo "== 2. zipを取って展開 =="
wget -O deliver.zip "$LINK" || { echo "zipの取得で止まりました。リンクの期限切れかもしれません"; exit 1; }
unzip -o deliver.zip || { echo "展開で止まりました"; exit 1; }
rm deliver.zip

echo "== 3. 変更内容の確認 =="
git status

echo ""
echo "コミット説明: $MSG"
echo "入れるファイル: ${FILES[*]}"
read -p "この内容でpushしますか？ [y/N] " ANS
if [ "$ANS" != "y" ] && [ "$ANS" != "Y" ]; then
  echo "中止しました。ファイルは展開済みのままです"
  exit 0
fi

echo "== 4. add / commit / push =="
git add "${FILES[@]}" || { echo "addで止まりました"; exit 1; }
git commit -m "$MSG" || { echo "commitで止まりました（変更が無い場合もここで止まります）"; exit 1; }
git push || { echo "pushで止まりました。commitは済んでいます"; exit 1; }

echo ""
echo "完了しました。ゆちに「完了」と伝えてください"
