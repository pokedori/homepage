#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REQUIREMENTS_FILE="${SCRIPT_DIR}/requirements.txt"

# 作業ディレクトリを共有フォルダに移動する
cd /python-container

# 依存関係ファイルが存在する場合だけ、Python パッケージをインストールする
if [ -f "${REQUIREMENTS_FILE}" ]; then
  echo "Installing Python dependencies from requirements.txt..."
  pip install -r "${REQUIREMENTS_FILE}"
fi

# 初期化が完了したことを通知する
echo "Python environment is ready."

# コンテナ起動後にそのままシェルを開けるようにする
exec bash
