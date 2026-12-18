#!/bin/bash
# check_site.sh — проверка, что сайт отвечает
# Запуск: ./check_site.sh [хост]   (по умолчанию localhost)

host="${1:-localhost}"
port=8082
url="http://${host}:${port}/"

code=$(curl -s -o /dev/null -w "%{http_code}" --max-time 5 "$url")

if [ "$code" = "200" ]; then
    echo "OK: сайт $url работает (код $code)"
else
    echo "ОШИБКА: сайт $url не отвечает (код $code)"
    exit 1
fi
