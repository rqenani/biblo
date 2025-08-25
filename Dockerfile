# Bibloteka (SQLite) — Docker (clean install)
FROM node:20-bullseye-slim

ENV NODE_ENV=production
WORKDIR /app

# Copy only server to keep image small
COPY server ./server

# Install deps
RUN npm --prefix server install --omit=dev

# Persist DB
ENV DATA_DIR=/app/data
RUN mkdir -p /app/data

EXPOSE 8080
HEALTHCHECK --interval=30s --timeout=5s --start-period=20s --retries=3 CMD node -e "fetch('http://localhost:8080/api/diag').then(r=>{if(!r.ok)process.exit(1)}).catch(()=>process.exit(1))"

CMD ["node","server/server.js"]
