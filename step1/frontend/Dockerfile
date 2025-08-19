# Multi-stage Dockerfile for React frontend
FROM node:20-alpine AS build
WORKDIR /app
COPY package.json package-lock.json* pnpm-lock.yaml* yarn.lock* ./
RUN if [ -f package-lock.json ]; then npm ci;         elif [ -f yarn.lock ]; then yarn install;         elif [ -f pnpm-lock.yaml ]; then npm i -g pnpm && pnpm i;         else npm i; fi
COPY . .
RUN npx vite build

FROM nginx:alpine AS runner
WORKDIR /usr/share/nginx/html
COPY --from=build /app/dist .
# Default Nginx serves index.html. No extra config needed here.
EXPOSE 80
CMD ["nginx", "-g", "daemon off;"]
