FROM node:22-alpine
WORKDIR /app
COPY svc-20261214222219/package.json svc-20261214222219/package-lock.json ./
RUN npm ci --omit=dev
COPY index.js ./
CMD ["node", "index.js"]
