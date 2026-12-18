# Inspector marks newer Alpine releases UNSUPPORTED_OS and scans nothing, so the vulnerable lodash never becomes a finding.
FROM node:22-bookworm-slim
WORKDIR /app
COPY svc-20261218111211/package.json svc-20261218111211/package-lock.json ./
RUN npm ci --omit=dev
COPY index.js ./
CMD ["node", "index.js"]
