FROM node:26-alpine
LABEL description="front"
WORKDIR /app

COPY package*.json ./
RUN npm ci

COPY . .
CMD ["npm", "run", "build"]