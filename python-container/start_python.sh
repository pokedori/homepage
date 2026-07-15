#!/bin/bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
LOCK_REQUIREMENTS_FILE="${SCRIPT_DIR}/requirements.lock.txt"
REQUIREMENTS_FILE="${SCRIPT_DIR}/requirements.txt"

# requirements.lock.txt の更新手順:
#   1. docker compose up -d python-dev
#   2. docker compose exec python-dev sh -lc '
#        cd /python-container &&
#        rm -rf /tmp/lockenv &&
#        python -m venv /tmp/lockenv &&
#        . /tmp/lockenv/bin/activate &&
#        pip install -U pip setuptools wheel &&
#        pip install -r requirements.txt &&
#        {
#          echo "# Generated from python-container/requirements.txt on $(python --version | awk "{print \$2}")"
#          echo "# via \`pip freeze\` in the \`python-dev\` container."
#          pip freeze | sort
#        } > requirements.lock.txt
#      '

# 作業ディレクトリを共有フォルダに移動する
cd /python-container

# lock ファイルを優先し、なければ通常の requirements.txt を使う
if [ -f "${LOCK_REQUIREMENTS_FILE}" ]; then
  echo "Installing Python dependencies from requirements.lock.txt..."
  pip install -r "${LOCK_REQUIREMENTS_FILE}"
elif [ -f "${REQUIREMENTS_FILE}" ]; then
  echo "Installing Python dependencies from requirements.txt..."
  pip install -r "${REQUIREMENTS_FILE}"
fi

# 初期化が完了したことを通知する
echo "Python environment is ready."

# コンテナ起動後にそのままシェルを開けるようにする
exec bash
