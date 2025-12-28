# ---------- STAGE 1: Builder ----------
FROM node:18-alpine AS builder
WORKDIR /app
COPY package.json package-lock.json* ./
RUN npm install --production
COPY . .



# ---------- STAGE 2: Final Image ----------
FROM node:18-alpine
WORKDIR /app
RUN addgroup -S appgroup && adduser -S appuser -G appgroup
COPY --from=builder /app .
ENV NODE_ENV=production
EXPOSE 3000
USER appuser
ENTRYPOINT ["npm", "start"]
