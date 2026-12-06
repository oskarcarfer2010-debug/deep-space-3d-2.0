FROM node:20-slim
WORKDIR /app
ENV NODE_ENV=production
ENV HOST=0.0.0.0

COPY package.json package-lock.json ./
RUN npm ci --omit=dev --no-audit --no-fund

COPY server-standalone.mjs ./server-standalone.mjs

EXPOSE 10000
CMD ["node", "server-standalone.mjs"]
