# Стадия 1: Сборка проекта
FROM node:20-alpine AS build-stage
WORKDIR /app

COPY package*.json yarn.lock* ./

# Используем yarn с игнорированием ошибок engine
RUN yarn install --frozen-lockfile --ignore-engines

COPY . .
RUN yarn build

# Стадия 2: Nginx
FROM nginx:alpine

COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build-stage /app/dist /usr/share/nginx/html