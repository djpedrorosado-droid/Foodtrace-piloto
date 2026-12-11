FROM node:22-alpine
WORKDIR /app
ADD foodtrace-app.tar.gz /app/
RUN npm ci --omit=dev --no-audit --no-fund
ENV NODE_ENV=production
USER node
EXPOSE 10000
CMD ["node","dist/apps/api/src/server.js"]
