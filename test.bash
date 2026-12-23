#!/bin/bash
# SPDX-FileCopyrightText: 2026 Koki Goto
# SPDX-License-Identifier: BSD-3-Clause

ng () {
    echo "${1}行目のテスト失敗" >&2
    res=1
}

res=0

# テスト用文章ファイルを作成
cat << 'EOT' > test.txt
これはテストです。
今日はいい天気です。

Pythonのテストをしています。
EOT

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
./text_analyzer missing.txt > output.txt 2> error.txt
[ $? -eq 1 ] || ng "$LINENO"
[ ! -s output.txt ] || ng "$LINENO"
grep -q "指定されたファイルが見つかりません。" error.txt || ng "$LINENO"

# 引数不足のエラーの確認
./text_analyzer > output.txt 2> error.txt
[ $? -eq 1 ] || ng "$LINENO"
[ ! -s output.txt ] || ng "$LINENO"
grep -q "使い方:" error.txt || ng "$LINENO"

# 結果表示
if [ "${res}" = 0 ]; then
     echo OK
else
     echo NG
fi

# テストファイル削除
rm -f test.txt error.txt output.txt

exit $res
