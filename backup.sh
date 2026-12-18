#!/bin/bash
# backup.sh — резервная копия папки сайта shop в архив .tar.gz
# Запуск: ./backup.sh [папка]   (по умолчанию ./shop)

SRC="${1:-shop}"
DATE=$(date +%Y-%m-%d_%H-%M-%S)
ARCHIVE="shop_copy_${DATE}.tar.gz"

if [ ! -d "$SRC" ]; then
    echo "Ошибка: папка $SRC не найдена"
    exit 1
fi

tar -czf "$ARCHIVE" "$SRC"
echo "Готово: создан архив $ARCHIVE"
