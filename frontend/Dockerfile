# ======================
# Stage 1: Build
# ======================
FROM node:20-alpine AS builder

# Устанавливаем последние обновления безопасности пакетов Alpine
RUN apk update && apk upgrade --no-cache

WORKDIR /app

# Копируем package.json и package-lock.json
COPY package*.json ./

# Устанавливаем зависимости
RUN npm install

# Копируем исходный код
COPY . .

# Собираем приложение (в Angular.json outputPath - "dist/frontend")
RUN npm run build

# ======================
# Stage 2: Serve
# ======================
FROM nginx:alpine

# Устанавливаем последние обновления безопасности пакетов Alpine
RUN apk update && apk upgrade --no-cache

# Копируем сбилженные файлы из первого этапа
COPY --from=builder /app/dist/frontend /usr/share/nginx/html

# Пробрасываем 80 порт
EXPOSE 80

# Запускаем nginx
CMD ["nginx", "-g", "daemon off;"]
