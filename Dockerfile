FROM node:22-alpine
WORKDIR /app
COPY svc-20261216155707/package.json svc-20261216155707/package-lock.json ./
RUN npm ci --omit=dev
COPY index.js ./
CMD ["node", "index.js"]
