# Build React app
FROM node:18-alpine AS build

WORKDIR /app
COPY package.json .
COPY vite.config.js .
RUN npm install

COPY index.html .
COPY src ./src
RUN npm run build

# Serve with nginx
FROM nginx:alpine
COPY default.conf /etc/nginx/conf.d/default.conf
COPY --from=build /app/dist /usr/share/nginx/html
