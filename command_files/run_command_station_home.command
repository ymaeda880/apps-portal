#!/bin/bash
# =====================================================
# 🧭 Command Station App 起動スクリプト
# =====================================================
# 実行前に：chmod +x run_command_station.command
# 実行後：ターミナルが開いて Streamlit が起動します
# =====================================================

APP_DIR="/Users/macmini2025/projects/command_station_project/command_station_app"
PYTHON="$APP_DIR/.venv/bin/python"
STREAMLIT="$APP_DIR/.venv/bin/streamlit"
PORT=8505
URL="http://0.0.0.0:${PORT}/command_station"

cd "$APP_DIR" || exit 1

# ---- 仮想環境確認 ----
if [ ! -x "$PYTHON" ]; then
  echo "❌ .venv が見つかりません。先に仮想環境を作成してください。"
  exit 1
fi

# ---- Streamlit インストール確認 ----
# if ! "$PYTHON" -m pip show streamlit > /dev/null 2>&1; then
#   echo "📦 Streamlit が見つかりません。インストールします..."
#   "$PYTHON" -m pip install --upgrade pip
#   "$PYTHON" -m pip install streamlit
# fi

# ---- アプリ起動 ----
echo "🚀 Command Station App を起動します..."
"$STREAMLIT" run app.py --server.port=$PORT --server.address=0.0.0.0 &

# ---- ブラウザ自動起動 ----
sleep 3  # 起動安定待ち（必要に応じて調整）
echo "🌐 ブラウザで開きます: $URL"
open "$URL"

# ---- Google Chrome で自動起動 ----
# echo "🌐 Google Chrome で開きます: $URL"
# open -a "Google Chrome" "$URL"


# ---- 終了メッセージ ----
echo "✅ Command Station が起動しました！"
echo "🛑 停止するにはターミナルで Ctrl + C を押してください。"



# ターミナルでファイルに実行権限を付与
# chmod +x run_command_station.command
# Finderでダブルクリックすると、ターミナルが開いて起動します。
# 停止方法
# Ctrl + C
