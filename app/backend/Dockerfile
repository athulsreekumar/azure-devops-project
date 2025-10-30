FROM node:20-alpine

WORKDIR /usr/src/app

ENV NODE_ENV=production

COPY package.json ./
COPY package-lock.json ./

RUN npm ci --omit=dev

COPY . .

EXPOSE 3001

CMD ["npm", "run", "start"]


