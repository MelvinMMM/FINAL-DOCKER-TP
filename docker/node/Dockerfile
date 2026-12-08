FROM node:20-bookworm-slim
LABEL description="front"
WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
CMD ["npm", "run", "build"]