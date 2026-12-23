#!/bin/bash
# SPDX-FileCopyrightText: 2026 Koki Goto
# SPDX-License-Identifier: BSD-3-Clause

ng () {
    echo "${1}行目のテスト失敗"
    res=1
}

res=0

# テスト用文章ファイルを作成
cat << 'EOF' > test.txt
これはテストです。
今日はいい天気です。

Pythonのテストをしています。
EOF

# text_analyzerを実行
out=$(./text_analyzer test.txt)

# ファイル読み込みの確認
echo "$out" | grep -q "ファイルを正常に読み込みました。" || ng "$LINENO"

# 各機能の出力確認
echo "$out" | grep -q "空白を除いた文字数： 36" || ng "$LINENO"
echo "$out" | grep -q "行数： 4" || ng "$LINENO"
echo "$out" | grep -q "段落数： 2" || ng "$LINENO"
echo "$out" | grep -q "文数： 3" || ng "$LINENO"

# 存在しないファイルのエラーの確認
 ./text_analyzer missing.txt > error.txt 2>&1
 [ $? -eq 1 ] || ng "$LINENO"
 grep -q "指定されたファイルが見つかりません。" error.txt || ng "$LINENO"

# 引数不足のエラーの確認
 ./text_analyzer > error.txt 2>&1
 [ $? -eq 1 ] || ng "$LINENO"

# 結果表示
[ "${res}" = 0 ] && echo OK

# テストファイル削除
rm -f test.txt error.txt

exit $res
