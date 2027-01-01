# extras 9ファイル 目次

> これは頭脳が正本。
> 最終更新：2027-01-02

対象: アプリ v600（2027-01-02、生活管理の数字を白にそろえ時間枠を詰めた。push・live一致・実機確認済み）。旧 extras.js は v445 で分割され、読み込み順は index.html の並びどおり。行番号は各ファイル内のもの。extras-*.js を変更したら、この目次は作り直す（生成元はセクション見出し `/* ===== ○○ ===== */`）。

生成時の照合: 変更ファイルは test.html の EXPECTED_FILES（サイズ＋SHA-256先頭12桁）と一致を確認済み（自己診断331/331合格。Playwright Chromiumでローカル配信して実行）。

## extras-common.js（654行 / 91,021バイト）

### セクション一覧

| 開始行 | 終了行 | 内容 |
|---:|---:|---|
| 1 | 3 | ファイルの頭書き |
| 4 | 18 | ==== |
| 19 | 25 | アコーディオン開閉（v494：アニメーション廃止、タップで即表示） |
| 26 | 117 | トースト / 確認ダイアログ |
| 118 | 237 | ダイアログのフォーカスとEscape（v372） |
| 238 | 268 | 部位分類の選択モーダル（履歴・日付シート共通。ブラウザ標準の <select> は使わない） |
| 269 | 294 | HIITの種類の選択モーダル（日付シートの「HIIT追加」用。部位選択と同じ黒×金。タップで即追加して閉じる） |
| 295 | 393 | チートデイ（v380）：日シート見出しのボタンで付け外しする。 |
| 394 | 433 | データ使用量（「設定」タブ：約◯KB） |
| 434 | 654 | ページ別ヘルプ（v350）：本文はここ1か所だけに持ち、各ページの「ヘルプ」とヘルプ目次が同じ showHelp を呼ぶ |

### 外部公開（window.* への代入）

| 行 | 名前 |
|---:|---|
| 20 | window.accAnim |
| 24 | window.accCloneClose |
| 59 | window.alert |
| 111 | window.showUndoToast |
| 171 | window.askConfirm |
| 207 | window.askReflect |
| 240 | window.pickPpl |
| 270 | window.pickHiit |
| 356 | window.pickCheat |
| 432 | window.paintDataUsage |
| 618 | window.showHelp |
| 638 | window.startSpotlight |

## extras-analysis.js（2,081行 / 139,660バイト）

### セクション一覧

| 開始行 | 終了行 | 内容 |
|---:|---:|---|
| 1 | 3 | ファイルの頭書き |
| 4 | 665 | 編集・分析（「編集・分析/設定」タブの上サブタブ「編集・分析」） |
| 666 | 745 | プロフィール（経験値・レベル・称号・得意種目。全部「記録から計算」する＝記録そのものが成長になる） |
| 746 | 906 | 共有カード（v386）：入口はプロフィールの「ゴリラカードを共有」だけ。 |
| 907 | 1030 | 実績（記録から計算するだけ。保存データは増やさない） |
| 1031 | 1538 | ローカル分析（「分析させる」）：端末内の記録だけから文章を組み立てる。外部AI・通信は一切なし |
| 1539 | 1752 | 根拠4つ（v526、v590で回転窓に追随）：結論と同じ窓で、判定の材料を詳しく出す。 |
| 1753 | 2081 | 相談文（v529） |

### 外部公開（window.* への代入）

| 行 | 名前 |
|---:|---|
| 65 | window.cardioMetOf |
| 68 | window.cardioKcalPerMin |
| 78 | window.cardioLabelOf |
| 79 | window.cardioKindOf |
| 1841 | window.consultTextBuild |
| 1842 | window.consultRecommendedId |
| 1860 | window.pickConsultText |
| 1983 | window.consultPreviewDialog |
| 2020 | window.openAiAnalysis |

## extras-top.js（1,248行 / 85,217バイト）

### セクション一覧

| 開始行 | 終了行 | 内容 |
|---:|---:|---|
| 1 | 3 | ファイルの頭書き |
| 4 | 188 | トップページ（玄関）と共通ページ（データ／ヘルプ／食事／種目の編集） |
| 189 | 489 | スポットライト案内（v471）：トップ全部を暗転＋金枠で順に照らす。 |
| 490 | 643 | 食事モード（トップのカロリー枠から入る。ホーム／食事／サプリの3タブ＋専用下バー） |
| 644 | 1022 | 回復量詳細ページ（v443）：トップの回復量枠タップで開く全画面。見るだけ（導線なし）。 |
| 1023 | 1248 | 微量栄養素ゲージ（v312。辞書の食品だけ反映、手入力は不明） |

### 外部公開（window.* への代入）

| 行 | 名前 |
|---:|---|
| 63 | window.topCardGo |
| 263 | window.startSpotlight |
| 322 | window.spotlightState |
| 399 | window.enterTop |
| 401 | window.navHome |
| 403 | window.goCalendar |
| 412 | window.gateGo |
| 454 | window.enterFitness |
| 465 | window.openAchievements |
| 467 | window.openSetPage |
| 476 | window.leaveSetPage |
| 478 | window.openHelpPage |
| 487 | window.leaveHelpPage |
| 488 | window.openMealPage |
| 489 | window.openSuppPage |
| 499 | window.mealTab |
| 600 | window.showRecoveryBasis |
| 888 | window.recImgFail |
| 914 | window.openRecPage |
| 988 | window.mhWeekMove |
| 989 | window.mhWeekToday |
| 990 | window.mhWPrev |
| 991 | window.mhWNext |
| 992 | window.mhWSave |
| 1004 | window.mhWDel |
| 1040 | window.miSetMode |

## extras-meal.js（2,472行 / 163,454バイト）

### セクション一覧

| 開始行 | 終了行 | 内容 |
|---:|---:|---|
| 1 | 3 | ファイルの頭書き |
| 4 | 422 | 入力ハブ（トップの下タブ「入力」から開く全画面：体重・睡眠・疲労感の入力＋食事/サプリのプリセット記録と履歴） |
| 423 | 529 | 食事管理（サンプルv5の形：合計→登録欄→プリセット。保存先は app-core の simple_meals） |
| 530 | 631 | 品目の後から編集（v382） |
| 632 | 684 | 品目編集のグラム連動（v479） |
| 685 | 1098 | Myレシピ（v324、v401でタブ化。材料の総量で登録し、グラムで小分けして1品として記録） |
| 1099 | 1144 | My辞書（v447 土台＋辞書ページ／v448 候補・連動・uses／v449 反映ダイアログ） |
| 1145 | 1962 | 反映（v449 段階3）：対象は mf が一致する品目だけ。同名の手入力は巻き込まない |
| 1963 | 2472 | == サプリ（食事ページの流用。フィールドは名前＋グラムのみ、グラムはメモ専用） == |

### 外部公開（window.* への代入）

| 行 | 名前 |
|---:|---|
| 38 | window.hubSlPrev |
| 39 | window.hubSlNext |
| 40 | window.hubSlSave |
| 51 | window.hubSlDel |
| 57 | window.hubFatSet |
| 94 | window.hubGoMealPreset |
| 95 | window.hubGoSuppPreset |
| 97 | window.hubRowTap |
| 99 | window.hubTogglePreset |
| 115 | window.hubMealRegister |
| 122 | window.hubSuppRegister |
| 151 | window.hubMealHistCopyDay |
| 152 | window.hubMealHistCopyEntry |
| 154 | window.hubMealHistRowTap |
| 155 | window.hubMealEntRowTap |
| 156 | window.hubMealHistToggleDay |
| 171 | window.hubMealHistToggleEntry |
| 232 | window.hubMfOpen |
| 311 | window.hubSuppHistCopyDay |
| 312 | window.hubSuppHistCopyEntry |
| 314 | window.hubSuppHistRowTap |
| 315 | window.hubSuppHistToggleDay |
| 365 | window.hubMealTabSet |
| 388 | window.enterMealMode |
| 421 | window.leaveMealPage |
| 561 | window.mealItemEditStart |
| 590 | window.mealItemEditCancel |
| 595 | window.mealItemEditApply |
| 747 | window.mealRecipeNameEditStart |
| 753 | window.mealRecipeNameSave |
| 757 | window.mealRecipeFinInput |
| 758 | window.mealRecipeSave |
| 801 | window.mealRecipeGramInput |
| 832 | window.mealRecipeRowTap |
| 849 | window.mealToggleRecipe |
| 868 | window.hubRecipeRowTap |
| 869 | window.hubRecipeRecordStart |
| 870 | window.hubToggleRecipe |
| 896 | window.hubRecipeRecord |
| 908 | window.mealRecipeDelete |
| 923 | window.mealRecipeEditStart |
| 935 | window.mealCancelRecipeEdit |
| 942 | window.mealDelRecipeWorkItem |
| 981 | window.mealListToggle |
| 1079 | window.mealCancelPresetEdit |
| 1080 | window.mealDelEditWorkItem |
| 1082 | window.mealNameEditStart |
| 1083 | window.mealNameSave |
| 1360 | window.openMyFoodPage |
| 1361 | window.leaveMyFoodPage |
| 1368 | window.mfSetUnit |
| 1378 | window.mfStep |
| 1379 | window.mfToggle |
| 1391 | window.mfEditStart |
| 1404 | window.mfCancelEdit |
| 1405 | window.mfNameEditStart |
| 1411 | window.mfNameSave |
| 1432 | window.mfDel |
| 1466 | window.mfSubmit |
| 1563 | window.mealDelEntryEditItem |
| 1564 | window.mealCancelEntryEdit |
| 1571 | window.mealEntryUpdate |
| 1589 | window.mealShiftDate |
| 1612 | window.mealToggleEntry |
| 1627 | window.mealTogglePreset |
| 1653 | window.mealRegister |
| 1662 | window.mealDelEntry |
| 1671 | window.mealDelPreset |
| 1675 | window.mealAddPreset |
| 1681 | window.mealDelDraftItem |
| 1752 | window.mealAddManual |
| 1764 | window.mealFormDone |
| 1845 | window.mealDest |
| 1955 | window.mealCommitDraft |
| 2016 | window.suppListToggle |
| 2086 | window.suppCancelPresetEdit |
| 2087 | window.suppDelEditWorkItem |
| 2089 | window.suppNameEditStart |
| 2090 | window.suppNameSave |
| 2131 | window.stockToggle |
| 2144 | window.stockEditOpen |
| 2145 | window.stockSave |
| 2159 | window.stockDelete |
| 2164 | window.suppDelEntryEditItem |
| 2165 | window.suppCancelEntryEdit |
| 2171 | window.suppEntryUpdate |
| 2188 | window.suppToggleEntry |
| 2203 | window.suppTogglePreset |
| 2229 | window.suppRegister |
| 2238 | window.suppDelEntry |
| 2247 | window.suppDelPreset |
| 2251 | window.suppAddPreset |
| 2257 | window.suppDelDraftItem |
| 2270 | window.suppMiToggle |
| 2304 | window.suppAddManual |
| 2312 | window.suppFormDone |
| 2371 | window.suppDest |
| 2440 | window.suppCommitDraft |
| 2448 | window.openEditPage |
| 2467 | window.leaveEditPage |

## extras-training.js（1,193行 / 78,591バイト）

### セクション一覧

| 開始行 | 終了行 | 内容 |
|---:|---:|---|
| 1 | 3 | ファイルの頭書き |
| 4 | 34 | 画面更新の入口（描画はここだけ。データを変える側は requestRender を1操作につき1回呼ぶ） |
| 35 | 83 | 履歴の開閉（シェブロン） |
| 84 | 128 | タイマー：終了時の発光・振動／時間表示を左右ボタンのギリギリまで拡大（要素が無くても止まらない） |
| 129 | 183 | タイマー：数字の背後の円形・放射状の目盛りリング（計器風） |
| 184 | 338 | 専用テンキー（kg／回／有酸素の分。OSのキーボードは出さない） |
| 339 | 442 | 折れ線グラフ（メイン線＝総合は金色・赤の実線＝推定1RMは固定） |
| 443 | 455 | 実効重量（v537：自重種目の第二段階。★登録済み種目は入力重量＋その日以前で一番新しい体重。 |
| 456 | 460 | 推移の計算式（全種目を Σ(実効重量+回数×0.1) で統一。真の総負荷 Σ(実効重量×回数) とは別物） |
| 461 | 479 | 推定1RM（その日の全セット中の最大値：実効重量 × (1 + 回数 / 30)） |
| 480 | 507 | 調子ラベル（日別推移 v の末尾で判定。同日は series() で合算済み。上から順に最初に当てはまったものを出す） |
| 508 | 548 | PRの種類判定：最大重量／推定1RM／同重量回数／総負荷量（最大重量・推定1RM・総負荷量は実効重量。 |
| 549 | 645 | 保存時のPR演出（saveWorkout から呼ばれる） |
| 646 | 647 | ホーム |
| 648 | 677 | 見る切り替え（表示だけの対象分割） |
| 678 | 713 | 表示する分割の選択モーダル（部位選択 pickPpl と同じ黒×金。現在の分割は金文字＋チェック） |
| 714 | 839 | 使う分割の変更（トレーニングホーム最上段左上のボタン） |
| 840 | 941 | 固定メニュー・テンプレート |
| 942 | 952 | 種目別の目標重量（simple_goals：{ 種目名: 目標kg }）。保存の窓口（transact）へ登録 |
| 953 | 973 | 種目→効く部位の対応（simple_muscle：{ 種目名: { 部位ID: 係数 } }）。保存の窓口（transact）へ登録 |
| 974 | 985 | 自重種目の登録リスト（simple_bw_exercises：[種目名]）。保存の窓口（transact）へ登録（v535） |
| 986 | 1117 | ダンベル種目の登録リスト（simple_db_exercises：[種目名]、v559。自重種目と同型。 |
| 1118 | 1137 | 身体データ（simple_body：設定／simple_weight：体重ログ）。保存の窓口（transact）へ登録 |
| 1138 | 1193 | 睡眠・疲労感（simple_sleep / simple_fatigue：体重ログと同じ形の日次ログ）。保存の窓口（transact）へ登録 |

### 外部公開（window.* への代入）

| 行 | 名前 |
|---:|---|
| 31 | window.requestRender |
| 62 | window.toggleExerciseAccordion |
| 181 | window.timerSync |
| 321 | window.Numpad |
| 552 | window.prSnap |
| 563 | window.prCheck |
| 564 | window.prTitle |
| 573 | window.isPR4 |
| 575 | window.showPRModal |
| 592 | window.showCardioModal |
| 680 | window.pickViewSplit |
| 702 | window.setViewSplit |
| 719 | window.pickUseSplit |
| 811 | window.todayType |
| 826 | window.shiftTodayType |
| 836 | window.homeType |
| 838 | window.homeViewType |
| 1108 | window.showUndoToast |
| 1162 | window.tplExport |
| 1164 | window.tplImport |
| 1171 | window.menuAddExercise |
| 1177 | window.tplSelect |

## extras-home.js（1,278行 / 87,874バイト）

### セクション一覧

| 開始行 | 終了行 | 内容 |
|---:|---:|---|
| 1 | 3 | ファイルの頭書き |
| 4 | 39 | ホーム：表示の状態（ホームの「入力」からのフォーム操作は homeFill のみ。フォームの状態は index.html） |
| 40 | 60 | アップ（ホームの1番上の種目の過去最大重量から 30%・60%・80% をフォームへセット） |
| 61 | 176 | 完遂バッジ（朱印）はトップの「今日の部位」へ移動した（renderTop の TT_MEDAL_HTML） |
| 177 | 273 | 種目の編集（画面全体。保存まで確定しない。戻る操作＝キャンセル） |
| 274 | 448 | 画面の重なり防止（メニュー編集／日付シート）と履歴スタックの同期 |
| 449 | 571 | カレンダー（編集・分析/設定タブの一番上。記録の編集・削除はここから開く日付シートに一本化） |
| 572 | 861 | 日付タップ：ボトムシート |
| 862 | 948 | 種目別の詳細ページ（ホームの種目行を開いて「詳細」→ 独立した全画面。右上の金の「✕」／戻る操作／余白タップで閉じる） |
| 949 | 1278 | 種目名の変更・統合（詳細ページの「名前変更」から） |

### 外部公開（window.* への代入）

| 行 | 名前 |
|---:|---|
| 6 | window.homeFill |
| 28 | window.homeContinue |
| 51 | window.homeWarmup |
| 419 | window.toggleOtherHide |
| 460 | window.calToggle |
| 468 | window.calShift |
| 753 | window.sheetDelHiit |
| 769 | window.toggleMealAccordion |
| 775 | window.toggleSuppAccordion |
| 782 | window.sheetMealEdit |
| 789 | window.sheetSuppEdit |
| 796 | window.sheetDelSuppEntry |
| 818 | window.sheetDelMealEntry |
| 839 | window.sheetEdit |
| 845 | window.__sheetEditTop |
| 853 | window.__sheetEditTop |

## extras-body.js（1,222行 / 86,289バイト）

### セクション一覧

| 開始行 | 終了行 | 内容 |
|---:|---:|---|
| 1 | 3 | ファイルの頭書き |
| 4 | 30 | 下タブ |
| 31 | 112 | スナップショット世代管理（端末内のみ・クラウドなし） |
| 113 | 122 | 身体データ（トップの下バーから開く専用ページ） |
| 123 | 282 | kcal調整の材料と有効な調整幅（v517）：調整幅の計算はここに一本化する。 |
| 283 | 450 | 実TDEE逆算（v304、v367で全件方式へ、v384で途切れ表示と区切り直し、v505で計算見直し）： |
| 451 | 806 | 自動目標の計算・ペース予測・停滞の説明（v369、v470で自動化）： |
| 807 | 931 | グラフ詳細ページ（v427）：トップの体重・摂取kcal推移枠タップで開く全画面。 |
| 932 | 1219 | 自動補正（第2弾）：体重の週平均の動きが目標の想定とずれたら、目標カロリーを少しずつ寄せる。 |
| 1220 | 1222 | テスト用窓口（test.html 専用。通常の画面からは使われない） |

### 外部公開（window.* への代入）

| 行 | 名前 |
|---:|---|
| 10 | window.resetCardioKindSel |
| 29 | window.switchTab |
| 59 | window.ensureDailySnapshot |
| 72 | window.restoreSnapshot |
| 239 | window.targetAdjustLine |
| 240 | window.adjMaterial |
| 241 | window.intakeAvgRecent |
| 563 | window.resetRealTdee |
| 580 | window.undoRealTdeeReset |
| 594 | window.showRealTdeeBasis |
| 822 | window.openGraphPage |
| 968 | window.openBodyPage |

## extras-tail.js（978行 / 63,002バイト）

### セクション一覧

| 開始行 | 終了行 | 内容 |
|---:|---:|---|
| 1 | 3 | ファイルの頭書き |
| 4 | 389 | HIITタイマー（有酸素タブで設定し、スタートで全画面ページを開いて実行する。v362） |
| 390 | 589 | CSV出力（v408）：記録を種類ごとの表で書き出す。読むだけで保存形式・計算は触らない。 |
| 590 | 978 | == 食品候補（food試作の検索を食事フォームへ、2026-12-07） == |

### 外部公開（window.* への代入）

| 行 | 名前 |
|---:|---|
| 80 | window.hiitMoveAdd |
| 97 | window.hiitMoveDel |
| 156 | window.hiitPreset |
| 304 | window.hiitStart |
| 328 | window.hiitPause |
| 355 | window.hiitStop |
| 465 | window.exportCsv |
| 467 | window.PPLTest |
| 892 | window.mcMiForItem |

## extras-household.js（1,506行 / 95,147バイト）

### セクション一覧

| 開始行 | 終了行 | 内容 |
|---:|---:|---|
| 1 | 0 | ファイルの頭書き |
| 1 | 1506 |  |

### 外部公開（window.* への代入）

| 行 | 名前 |
|---:|---|
| 1171 | window.goCalendar |
| 1174 | window.hhEnter |
| 1175 | window.hhState |
| 1176 | window.hhCalc |
