FROM node:24-alpine
WORKDIR /app
COPY package.json package-lock.json ./
RUN npm ci --omit=dev
COPY server.js db.js ./
COPY public/ ./public/
COPY LICENSE ./
USER node
EXPOSE 3025
CMD ["node", "server.js"]
