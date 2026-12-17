#!/usr/bin/env sh
set -eu

PROJECT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
VENV_PYTHON="$PROJECT_DIR/.venv/bin/python"

if [ ! -x "$VENV_PYTHON" ]; then
    echo "Виртуальное окружение не найдено. Сначала выполните: ./build.sh" >&2
    exit 1
fi

cd "$PROJECT_DIR"
exec "$VENV_PYTHON" -m streamlit run app.py
