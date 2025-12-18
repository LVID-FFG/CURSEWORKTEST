#!/bin/bash
echo "КУЛИНАРНАЯ КНИГИ"
echo ""

# Проверка Docker
if ! docker ps &> /dev/null; then
    echo "Docker не запущен. Запустите Docker Desktop"
    exit 1
fi

# Проверяем, есть ли образ
if ! docker image inspect cookbook-app &> /dev/null; then
    echo "Образ cookbook-app не найден!"
    echo "Сначала выполните: docker build -t cookbook-app ."
    exit 1
fi

# Останавливаем старый контейнер
docker stop cookbook-app 2>/dev/null || true
docker rm cookbook-app 2>/dev/null || true

# Разрешаем доступ к X11
xhost +local:docker > /dev/null 2>&1

echo "Запуск контейнера..."
echo ""

# Запуск контейнера с volume для данных PostgreSQL
docker run -it --rm \
    --name cookbook-app \
    -e DISPLAY=$DISPLAY \
    -v /tmp/.X11-unix:/tmp/.X11-unix:rw \
    -v $HOME/.Xauthority:/home/appuser/.Xauthority:rw \
    -v cookbook-db-data:/var/lib/postgresql/14/main \
    cookbook-app