FROM node:22-alpine
WORKDIR /app
COPY svc-20261203052412/package.json svc-20261203052412/package-lock.json ./
RUN npm ci --omit=dev
COPY index.js ./
CMD ["node", "index.js"]
