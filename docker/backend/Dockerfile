# Sample multi-stage Dockerfile for backend (Node.js)
FROM node:18-alpine AS build
WORKDIR /app
COPY package*.json ./
RUN npm ci --only=production
COPY . .
RUN npm run build

FROM node:18-alpine
WORKDIR /app
COPY --from=build /app ./
USER node
EXPOSE 8080
CMD ["node", "dist/index.js"]
