FROM node:20-bookworm-slim
LABEL description="node"
WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
CMD ["npm", "run", "build"]