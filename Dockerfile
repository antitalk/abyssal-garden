# Этап сборки: npm ci + npm run build -> /app/index.html
FROM node:20-alpine AS build
WORKDIR /app/source
COPY source/package.json source/package-lock.json ./
RUN npm ci
COPY source/ .
RUN npm run build
# build.mjs пишет результат на уровень выше source/, т.е. в /app/index.html

# Этап раздачи: nginx раздаёт готовый index.html
FROM nginx:alpine
COPY docker/nginx.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/index.html /usr/share/nginx/html/index.html
EXPOSE 80
