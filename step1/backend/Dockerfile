# Multi-stage Dockerfile for Node backend
FROM node:20-alpine AS deps
WORKDIR /app
COPY package.json package-lock.json* pnpm-lock.yaml* yarn.lock* ./
RUN if [ -f package-lock.json ]; then npm ci --only=production;         elif [ -f yarn.lock ]; then yarn install --production;         elif [ -f pnpm-lock.yaml ]; then npm i -g pnpm && pnpm i --prod;         else npm i --only=production; fi

FROM node:20-alpine AS runner
WORKDIR /app
ENV NODE_ENV=production
COPY --from=deps /app/node_modules /app/node_modules
COPY server.js .
EXPOSE 4000
CMD ["node", "server.js"]
