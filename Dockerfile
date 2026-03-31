# Базовый образ легковесного веб-сервера
FROM nginx:alpine

# Удаляем дефолтную страницу Nginx (хорошая практика)
RUN rm -rf /usr/share/nginx/html/*

COPY ./nginx.conf /etc/nginx/nginx.conf

# Копируем файлы нашего статического сайта в папку сервера
COPY ./index.html /usr/share/nginx/html/

# Открываем 80 порт для трафика
EXPOSE 80

# Команда для запуска Nginx в фоновом режиме
CMD ["nginx", "-g", "daemon off;"]