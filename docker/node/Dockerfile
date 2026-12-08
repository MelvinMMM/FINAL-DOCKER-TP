FROM node:26-alpine
LABEL description="front"
WORKDIR /src/app

COPY package*.json ./
RUN npm ci

COPY . .
CMD ["npm", "run", "build"]