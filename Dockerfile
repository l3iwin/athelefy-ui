FROM node:20-alpine

RUN apk add --no-cache git bash

WORKDIR /app

COPY package*.json ./
RUN npm install
# Mantido para não partir o build. Idealmente corre "ng add @angular/material" no projeto e apaga esta linha.
RUN npm install @angular/material @angular/cdk

COPY . .

EXPOSE 4200

CMD ["npx", "ng", "serve", "--host", "0.0.0.0", "--poll", "2000"]