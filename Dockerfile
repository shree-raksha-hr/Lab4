#Build stage
FROM node:latest AS build

WORKDIR /app

COPY package*.json ./
RUN npm install

COPY . .

#Stage 2
FROM node:latest

COPY --from=build /app /app

EXPOSE 5000

CMD ["node", "app/server.js"]
