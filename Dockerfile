# API de Bodeguita (Node.js 22, sin dependencias externas: usa node:sqlite)
FROM node:22-slim
WORKDIR /app
COPY package.json ./
COPY server ./server
# La base de datos se guarda en /data (monta aquí un disco/volumen persistente si el servidor lo ofrece)
RUN mkdir -p /data
ENV NODE_ENV=production PORT=3001 DB_FILE=/data/bodeguita.db
EXPOSE 3001
CMD ["node", "server/server.js"]
