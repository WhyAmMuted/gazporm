#!/usr/bin/env sh
set -eu

PROJECT_DIR=$(CDPATH= cd -- "$(dirname -- "$0")" && pwd)
VENV_DIR="$PROJECT_DIR/.venv"

if command -v python3 >/dev/null 2>&1; then
    PYTHON=python3
elif command -v python >/dev/null 2>&1; then
    PYTHON=python
else
    echo "Ошибка: Python 3 не найден. Установите Python 3.10+ и повторите попытку." >&2
    exit 1
fi

if ! command -v cargo >/dev/null 2>&1; then
    echo "Ошибка: Cargo не найден. Установите Rust (rustc/cargo) и повторите попытку." >&2
    exit 1
fi

cd "$PROJECT_DIR"

if [ ! -x "$VENV_DIR/bin/python" ]; then
    echo "Создание виртуального окружения: $VENV_DIR"
    "$PYTHON" -m venv "$VENV_DIR"
fi

echo "[1/4] [#####---------------] Обновление pip..."
"$VENV_DIR/bin/python" -m pip install --progress-bar on --upgrade pip

echo "[2/4] [##########----------] Установка Python-зависимостей..."
echo "      Скачивания показываются индикатором pip; сборка Rust ниже покажет cargo-логи."
"$VENV_DIR/bin/python" -m pip install --progress-bar on --verbose -e .

echo "[3/4] [###############-----] Проверка Rust-кода..."
cargo test

echo "[4/4] [####################] Сборка завершена."
